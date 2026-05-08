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

    // Write pixel into line buffer and read the oldest pixel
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

    // Step 2: Declare line buffers
    reg [DATA_W-1:0] shift_reg[KERNEL_SIZE-1:0];
    wire [DATA_W-1:0] line_buffer_out[KERNEL_SIZE-2:0];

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

    // Step 3: Assemble the 2D convolution window using line buffers and shift register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            pixel_out <= 0;
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift register to hold the current line
            shift_reg[0] <= pixel_in;
            for (i = 1; i < KERNEL_SIZE; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end

            // Step 4: Convolution Operation
            integer j, k;
            reg [DATA_W+GAIN_W+$clog2(KERNEL_SIZE*KERNEL_SIZE)-1:0] accumulator;
            accumulator = 0;
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                for (k = 0; k < KERNEL_SIZE; k = k + 1) begin
                    if (j == 0) begin
                        accumulator = accumulator + shift_reg[k] * COEFFS[j*KERNEL_SIZE + k];
                    end else begin
                        accumulator = accumulator + line_buffer_out[j-1] * COEFFS[j*KERNEL_SIZE + k];
                    end
                end
            end

            // Step 5: Padding Logic
            // Assuming zero-padding for simplicity; logic can be extended for replicate-padding
            if (/* condition for padding logic */) begin
                // Add padding logic here if necessary
            end

            // Step 6: Output Logic
            pixel_out <= accumulator;
            valid_out <= 1;  // Output is valid after window is filled
        end else begin
            valid_out <= 0;
        end
    end
endmodule