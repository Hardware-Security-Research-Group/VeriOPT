`timescale 1ns/1ns

// Helper module for Line Buffer
module line_buffer #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64
) (
    input clk,
    input rst,
    input shift_enable,
    input [DATA_W-1:0] pixel_in,
    output [DATA_W-1:0] pixel_out
);
    reg [DATA_W-1:0] buffer [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all buffer values to zero
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (shift_enable) begin
            // Shift buffer contents
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= pixel_in;
        end
    end

    assign pixel_out = buffer[IMG_WIDTH-1];
endmodule

// Main module for 2D Convolution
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

    // Step 2: Instantiate Line Buffers
    wire [DATA_W-1:0] line_buffer_out[KERNEL_SIZE-1:0];
    genvar i;
    generate
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin : gen_line_buffers
            line_buffer #(.DATA_W(DATA_W), .IMG_WIDTH(IMG_WIDTH)) lb (
                .clk(clk),
                .rst(rst),
                .shift_enable(valid_in),
                .pixel_in((i == 0) ? pixel_in : line_buffer_out[i-1]),
                .pixel_out(line_buffer_out[i])
            );
        end
    endgenerate

    // Step 3: Assemble 2-D Window
    reg [DATA_W-1:0] window[KERNEL_SIZE*KERNEL_SIZE-1:0];
    integer j, k;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                window[j] <= 0;
            end
        end else if (valid_in) begin
            // Fill the window with the appropriate pixels
            for (j = 0; j < KERNEL_SIZE-1; j = j + 1) begin
                for (k = 0; k < KERNEL_SIZE; k = k + 1) begin
                    window[j*KERNEL_SIZE+k] <= line_buffer_out[j];
                end
            end
            for (k = 0; k < KERNEL_SIZE; k = k + 1) begin
                window[(KERNEL_SIZE-1)*KERNEL_SIZE+k] <= pixel_in;
            end
        end
    end

    // Step 4: Convolution Calculation
    reg [DATA_W+GAIN_W+3:0] accumulator; // Assuming max kernel size of 7x7
    reg signed [DATA_W-1:0] coeffs[KERNEL_SIZE*KERNEL_SIZE-1:0];
    integer l;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
        end else if (valid_in) begin
            accumulator <= 0;
            for (l = 0; l < KERNEL_SIZE*KERNEL_SIZE; l = l + 1) begin
                accumulator <= accumulator + (window[l] * coeffs[l]);
            end
        end
    end

    // Step 5: Valid Signal Management
    reg valid_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_reg <= 0;
        end else begin
            valid_reg <= valid_in;
        end
    end

    // Step 6: Padding Management
    // Implement zero-padding, replicate-padding, or mirror-padding
    reg [DATA_W-1:0] padded_pixel;
    integer current_row, current_col;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            padded_pixel <= 0;
            current_row <= 0;
            current_col <= 0;
        end else if (valid_in) begin
            // Fix: Implement zero-padding condition
            // Specifically handle pixels at the border with zero-padding
            if (current_row < KERNEL_SIZE/2 || current_row >= IMG_WIDTH - KERNEL_SIZE/2 ||
                current_col < KERNEL_SIZE/2 || current_col >= IMG_WIDTH - KERNEL_SIZE/2) begin
                padded_pixel <= 0; // Zero-padding
            end else begin
                padded_pixel <= pixel_in;
            end

            // Update current row and column indices
            if (current_col == IMG_WIDTH - 1) begin
                current_col <= 0;
                current_row <= current_row + 1;
            end else begin
                current_col <= current_col + 1;
            end
        end
    end

    // Step 7: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
        end else begin
            pixel_out <= accumulator[DATA_W+GAIN_W+3:GAIN_W];
            valid_out <= valid_reg;
        end
    end

endmodule