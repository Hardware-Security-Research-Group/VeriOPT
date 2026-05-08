`timescale 1ns / 1ps

module unsharp_mask #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8,
    parameter KERNEL_SIZE = 3
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output reg [PIXEL_W-1:0] pixel_out,
    output reg valid_out
);

// Stage 1: Gaussian Blur using a 3x3 stencil
// Line Buffers and Convolution Logic
reg [PIXEL_W-1:0] line_buffer [0:2][0:IMG_WIDTH-1];

// Explicitly declare each coefficient of the Gaussian Kernel
localparam [3:0] GAUSSIAN_KERNEL_0 = 4;
localparam [3:0] GAUSSIAN_KERNEL_1 = 8;
localparam [3:0] GAUSSIAN_KERNEL_2 = 4;
localparam [3:0] GAUSSIAN_KERNEL_3 = 8;
localparam [3:0] GAUSSIAN_KERNEL_4 = 16;
localparam [3:0] GAUSSIAN_KERNEL_5 = 8;
localparam [3:0] GAUSSIAN_KERNEL_6 = 4;
localparam [3:0] GAUSSIAN_KERNEL_7 = 8;
localparam [3:0] GAUSSIAN_KERNEL_8 = 4;

// Changed from wire to reg to allow assignment in always block
reg [PIXEL_W+3:0] blurred_pixel; // Assuming some bits for accumulation

// Stage 2: Pointwise Subtraction
// Compute high-frequency component: original - blurred
// Changed from wire to reg to allow assignment in always block
reg [PIXEL_W:0] high_freq_component; // Allow for potential negative value
// Changed from wire to reg to allow assignment in always block
reg [PIXEL_W-1:0] clamped_high_freq;

// Stage 3: Pointwise Scaling
// Multiply high-frequency component by gain
// Changed from wire to reg to allow assignment in always block
reg [PIXEL_W+GAIN_W-1:0] scaled_high_freq;

// Stage 4: Reconstruction
// Add scaled high-frequency back to original image
// Changed from wire to reg to allow assignment in always block
reg [PIXEL_W:0] sharpened_pixel;

// Line buffer implementation and convolution
integer i, j;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all line buffers and outputs
        for (i = 0; i < 3; i = i + 1) begin
            for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                line_buffer[i][j] <= 0;
            end
        end
        pixel_out <= 0;
        valid_out <= 0;
    end else if (valid_in) begin
        // Shift the line buffers and insert new pixel
        for (j = 0; j < IMG_WIDTH; j = j + 1) begin
            if (j == 0) begin
                line_buffer[2][j] <= line_buffer[1][j];
                line_buffer[1][j] <= line_buffer[0][j];
                line_buffer[0][j] <= pixel_in;
            end else begin
                line_buffer[2][j] <= line_buffer[2][j-1];
                line_buffer[1][j] <= line_buffer[1][j-1];
                line_buffer[0][j] <= line_buffer[0][j-1];
            end
        end

        // Convolution for Gaussian Blur using explicit kernel coefficients
        blurred_pixel <= (
            line_buffer[0][0] * GAUSSIAN_KERNEL_0 +
            line_buffer[0][1] * GAUSSIAN_KERNEL_1 +
            line_buffer[0][2] * GAUSSIAN_KERNEL_2 +
            line_buffer[1][0] * GAUSSIAN_KERNEL_3 +
            line_buffer[1][1] * GAUSSIAN_KERNEL_4 +
            line_buffer[1][2] * GAUSSIAN_KERNEL_5 +
            line_buffer[2][0] * GAUSSIAN_KERNEL_6 +
            line_buffer[2][1] * GAUSSIAN_KERNEL_7 +
            line_buffer[2][2] * GAUSSIAN_KERNEL_8
        ) >> 6; // Right shift to normalize

        // Compute high-frequency component
        high_freq_component <= {1'b0, pixel_in} - {1'b0, blurred_pixel[PIXEL_W-1:0]};
        clamped_high_freq <= high_freq_component[PIXEL_W] ? 0 : high_freq_component[PIXEL_W-1:0];

        // Amplify high-frequency component
        scaled_high_freq <= clamped_high_freq * gain;

        // Reconstruction: Add back to original
        sharpened_pixel <= {1'b0, pixel_in} + scaled_high_freq[PIXEL_W+GAIN_W-1:GAIN_W];

        // Clamp final output to 8 bits
        pixel_out <= sharpened_pixel[PIXEL_W] ? 8'hFF : sharpened_pixel[PIXEL_W-1:0];
        valid_out <= 1;
    end else begin
        valid_out <= 0;
    end
end

endmodule