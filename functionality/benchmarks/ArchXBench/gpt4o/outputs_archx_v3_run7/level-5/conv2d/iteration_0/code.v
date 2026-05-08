`timescale 1ns/1ns

// Helper module for line buffer, used for storing lines of the image
module line_buffer #(parameter DATA_W = 8, parameter IMG_WIDTH = 64) (
    input clk,
    input rst,
    input valid_in,
    input [DATA_W-1:0] pixel_in,
    output [DATA_W-1:0] pixel_out
);
    // Declare buffer memory for a single line
    reg [DATA_W-1:0] buffer_mem [0:IMG_WIDTH-1];
    integer i;

    // Shift register logic to store incoming pixels
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer_mem[i] <= 0;
            end
        end else if (valid_in) begin
            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                buffer_mem[i+1] <= buffer_mem[i];
            end
            buffer_mem[0] <= pixel_in;
        end
    end

    // Output the last pixel in the buffer (oldest)
    assign pixel_out = buffer_mem[IMG_WIDTH-1];
endmodule

// Main conv2d module
module conv2d #(
    parameter DATA_W      = 8,
    parameter IMG_WIDTH   = 64,
    parameter KERNEL_SIZE = 3,
    parameter GAIN_W      = 4
) (
    input                       clk,
    input                       rst,
    input                       valid_in,
    input  [DATA_W-1:0]         pixel_in,
    output                      valid_out,
    output [DATA_W+GAIN_W-1:0]  pixel_out
);

    // Calculate additional parameters
    localparam ACC_WIDTH = DATA_W + GAIN_W + $clog2(KERNEL_SIZE*KERNEL_SIZE);

    // Declare registers and wires
    reg [DATA_W-1:0] window_reg [0:KERNEL_SIZE*KERNEL_SIZE-1];
    reg [ACC_WIDTH-1:0] accumulator;
    reg [DATA_W-1:0] coeffs [0:KERNEL_SIZE*KERNEL_SIZE-1];
    reg valid_pipeline [0:KERNEL_SIZE-1];

    // Line buffers to hold (KERNEL_SIZE-1) lines
    wire [DATA_W-1:0] line_out [0:KERNEL_SIZE-2];
    genvar i;
    generate
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin : line_buffers
            line_buffer #(
                .DATA_W(DATA_W),
                .IMG_WIDTH(IMG_WIDTH)
            ) lb (
                .clk(clk),
                .rst(rst),
                .valid_in(valid_in),
                .pixel_in((i == 0) ? pixel_in : line_out[i-1]),
                .pixel_out(line_out[i])
            );
        end
    endgenerate

    // Assembling the 2-D window
    integer j;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (j = 0; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                window_reg[j] <= 0;
            end
        end else if (valid_in) begin
            window_reg[0] <= pixel_in;
            for (j = 1; j < KERNEL_SIZE*KERNEL_SIZE; j = j + 1) begin
                window_reg[j] <= window_reg[j-1];
            end
        end
    end

    // Dot product calculation
    integer k;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
        end else if (valid_in) begin
            accumulator <= 0;
            for (k = 0; k < KERNEL_SIZE*KERNEL_SIZE; k = k + 1) begin
                accumulator <= accumulator + window_reg[k] * coeffs[k];
            end
        end
    end

    // Valid pipeline logic
    integer m;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (m = 0; m < KERNEL_SIZE; m = m + 1) begin
                valid_pipeline[m] <= 0;
            end
        end else begin
            valid_pipeline[0] <= valid_in;
            for (m = 1; m < KERNEL_SIZE; m = m + 1) begin
                valid_pipeline[m] <= valid_pipeline[m-1];
            end
        end
    end

    // Assign final output
    assign valid_out = valid_pipeline[KERNEL_SIZE-1];
    assign pixel_out = accumulator[ACC_WIDTH-1:GAIN_W];

endmodule