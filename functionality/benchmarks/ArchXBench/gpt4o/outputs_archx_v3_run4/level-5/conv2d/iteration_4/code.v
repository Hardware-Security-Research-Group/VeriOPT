`timescale 1ns/1ns

// Helper Module: Line Buffer
module line_buffer #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64
) (
    input wire clk,
    input wire rst,
    input wire [DATA_W-1:0] data_in,
    output wire [DATA_W-1:0] data_out
);
    reg [DATA_W-1:0] buffer [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Ensure all elements in the buffer are reset properly
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else begin
            buffer[0] <= data_in;
            for (i = 1; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= buffer[i-1];
            end
        end
    end

    assign data_out = buffer[IMG_WIDTH-1];
endmodule

// Main Module: 2D Convolution
module conv2d #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W = 4,
    parameter signed [DATA_W-1:0] COEFFS [0:KERNEL_SIZE*KERNEL_SIZE-1] = '{1,1,1,1,1,1,1,1,1} // Example coefficients
) (
    input wire clk,
    input wire rst,
    input wire valid_in,
    input wire [DATA_W-1:0] pixel_in,
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

    // Step 2: Line Buffers and Shift Register
    wire [DATA_W-1:0] line_buffer_out [0:KERNEL_SIZE-2];
    generate
        genvar i;
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin : line_buffers
            line_buffer #(
                .DATA_W(DATA_W),
                .IMG_WIDTH(IMG_WIDTH)
            ) line_buffer_inst (
                .clk(clk),
                .rst(rst),
                .data_in(i == 0 ? pixel_in : line_buffer_out[i-1]),
                .data_out(line_buffer_out[i])
            );
        end
    endgenerate

    // Shift Register for the Convolution Window
    reg [DATA_W-1:0] shift_reg [0:KERNEL_SIZE*KERNEL_SIZE-1];

    // Initialize integer variable `j` for loop indexing
    integer j;

    // Step 3: Convolution Window Assembly
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            pixel_out <= 0;
            // Fix: Reset the entire shift register
            for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                shift_reg[j] <= 0;
            end
        end else if (valid_in) begin
            shift_reg[0] <= pixel_in;
            for (j = 1; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                // Properly update shift register with previous values
                shift_reg[j] <= j < KERNEL_SIZE ? line_buffer_out[j-1] : shift_reg[j-KERNEL_SIZE];
            end
            valid_out <= 1;
        end else begin
            valid_out <= 0; // Fix: Ensure valid_out is reset when not processing
        end
    end

    // Step 4: Matrix-Vector Dot Product
    reg [DATA_W+GAIN_W+3:0] accumulator; // Accumulate in a wider register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0; // Fix: Reset accumulator on reset
        end else if (valid_out) begin
            accumulator <= 0;
            // Properly accumulate dot product result
            for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                accumulator <= accumulator + shift_reg[j] * COEFFS[j];
            end
            pixel_out <= accumulator[DATA_W+GAIN_W-1:0]; // Step 5: Accumulation and Rounding
        end else begin
            pixel_out <= 0; // Fix: Ensure pixel_out is reset when not processing
        end
    end

    // Ensure all necessary signals are reset and managed correctly

endmodule