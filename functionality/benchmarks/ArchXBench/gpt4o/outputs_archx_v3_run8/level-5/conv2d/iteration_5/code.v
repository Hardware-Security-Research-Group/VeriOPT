// Revised line buffer module for storing image rows
module line_buffer #(parameter DATA_W = 8, parameter IMG_WIDTH = 64) (
    input clk,
    input rst,
    input [DATA_W-1:0] pixel_in,
    input shift_enable,
    output reg [DATA_W-1:0] pixel_out[0:IMG_WIDTH-1]
);
    reg [DATA_W-1:0] buffer[0:IMG_WIDTH-1];

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize buffer to zero on reset
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (shift_enable) begin
            // Shift pixels in the buffer
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= pixel_in;
        end
    end

    // Assign the current state of the line buffer to output
    always @(*) begin
        for (i = 0; i < IMG_WIDTH; i = i + 1) begin
            pixel_out[i] = buffer[i];
        end
    end
endmodule

// Main conv2d module
module conv2d #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W = 4
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

    // Declare line buffers
    reg [DATA_W-1:0] line_buffers[0:KERNEL_SIZE-2][0:IMG_WIDTH-1]; // (KERNEL_SIZE-1) line buffers

    // Instantiate line buffers
    genvar i;
    generate
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin : line_buffer_gen
            line_buffer #(DATA_W, IMG_WIDTH) lb (
                .clk(clk),
                .rst(rst),
                .pixel_in(i == 0 ? pixel_in : line_buffers[i-1][0]),
                .shift_enable(valid_in),
                .pixel_out() // Fix: No direct connection with array slice
            );
        end
    endgenerate

    // Element-wise assignment for line buffer output
    always @(posedge clk) begin
        integer j;
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin
            for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                line_buffers[i][j] <= line_buffer_gen[i].lb.buffer[j];
            end
        end
    end

    // Step 3: Shift register for current column of pixels
    reg [DATA_W-1:0] current_window[0:KERNEL_SIZE*KERNEL_SIZE-1];

    // Step 4: Construct 2D convolution window
    integer j, k;
    always @(*) begin
        // Fix: Ensure indices are within valid range
        for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
            for (k = 0; k < KERNEL_SIZE; k = k + 1) begin
                if (j == 0) begin
                    current_window[j*KERNEL_SIZE+k] = line_buffers[j][k];
                end else if (j > 0 && j <= KERNEL_SIZE-2) begin // Prevent negative index
                    current_window[j*KERNEL_SIZE+k] = line_buffers[j-1][k];
                end
            end
        end
    end

    // Step 5: Dot product calculation
    reg signed [DATA_W+GAIN_W+4:0] accumulator; // Accumulator for the dot product

    // Initialize kernel coefficients
    reg signed [DATA_W-1:0] coeffs[KERNEL_SIZE*KERNEL_SIZE-1:0] = {
        // Example coefficients for a 3x3 kernel
        1, 0, -1,
        1, 0, -1,
        1, 0, -1
    };

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
        end else begin
            // Fix: Use loop to calculate dot product safely
            accumulator <= 0;
            for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                accumulator <= accumulator + current_window[j] * coeffs[j];
            end
        end
    end

    // Step 6: Accumulation and optional rounding
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            pixel_out <= accumulator[DATA_W+GAIN_W+4:4]; // Optional rounding
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule