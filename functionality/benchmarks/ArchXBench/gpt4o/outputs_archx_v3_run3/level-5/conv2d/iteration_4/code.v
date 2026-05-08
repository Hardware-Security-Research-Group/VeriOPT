`timescale 1ns/1ps

// Line Buffer Module
module line_buffer #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64
) (
    input clk,
    input rst,
    input [DATA_W-1:0] pixel_in,
    output reg [DATA_W-1:0] pixel_out
);
    // Internal memory for the line buffer
    reg [DATA_W-1:0] buffer[0:IMG_WIDTH-1];
    reg [$clog2(IMG_WIDTH)-1:0] write_ptr;

    // Fix: Ensure wrap logic is correctly implemented with modulo operation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            write_ptr <= 0;
            pixel_out <= 0;
        end else begin
            pixel_out <= buffer[write_ptr];
            buffer[write_ptr] <= pixel_in;
            write_ptr <= (write_ptr + 1) % IMG_WIDTH; // Wrap logic for addressing
        end
    end
endmodule

// Convolution Module
module conv2d #(
    parameter DATA_W = 8,
    parameter IMG_WIDTH = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W = 4,
    parameter [DATA_W-1:0] COEFFS[KERNEL_SIZE*KERNEL_SIZE] = '{default: 'd0}
) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output reg valid_out,
    output reg [DATA_W+GAIN_W-1:0] pixel_out
);

    // Declare line buffers and shift register
    reg [DATA_W-1:0] shift_reg[KERNEL_SIZE-1:0];
    wire [DATA_W-1:0] line_buffer_out[KERNEL_SIZE-2:0];

    // Fix: Ensure generate block is properly closed and syntax is correct
    genvar i;
    generate
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin : line_buffers
            line_buffer #(.DATA_W(DATA_W), .IMG_WIDTH(IMG_WIDTH)) lb (
                .clk(clk),
                .rst(rst),
                .pixel_in((i == 0) ? pixel_in : line_buffer_out[i-1]),
                .pixel_out(line_buffer_out[i])
            );
        end
    endgenerate

    // Assemble the 2D convolution window using line buffers and shift register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            pixel_out <= 0;
            integer j; // Fix: Declare integer variables inside the procedural block
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                shift_reg[j] <= 0;
            end
        end else if (valid_in) begin
            // Shift register to hold the current line
            shift_reg[0] <= pixel_in;
            integer k; // Declare inside the block to ensure scope
            for (k = 1; k < KERNEL_SIZE; k = k + 1) begin
                shift_reg[k] <= shift_reg[k-1];
            end

            // Fix: Convolution Operation with corrected indexing and accumulator
            // Ensure the use of integer for loop control variables
            reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] accumulator;
            accumulator = 0;
            integer x, y; // Declare inside the block to ensure scope
            for (x = 0; x < KERNEL_SIZE; x = x + 1) begin
                for (y = 0; y < KERNEL_SIZE; y = y + 1) begin
                    if (x == 0) begin
                        accumulator = accumulator + shift_reg[y] * COEFFS[x*KERNEL_SIZE + y];
                    end else begin
                        accumulator = accumulator + line_buffer_out[x-1] * COEFFS[x*KERNEL_SIZE + y];
                    end
                end
            end

            // Output Logic
            pixel_out <= accumulator;
            valid_out <= 1;  // Output is valid after window is filled
        end else begin
            valid_out <= 0;
        end
    end
endmodule