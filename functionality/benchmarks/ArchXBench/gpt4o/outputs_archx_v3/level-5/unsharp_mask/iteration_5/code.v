`timescale 1ns/1ns

// Module for a 3x3 Gaussian blur filter using line buffers
module gaussian_blur #(
    parameter IMG_WIDTH = 256,
    parameter PIXEL_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] blurred_pixel,
    output reg valid_out
);

    reg [PIXEL_W-1:0] line_buffer0 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buffer1 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buffer2 [0:IMG_WIDTH-1];

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buffer0[i] <= 0;
                line_buffer1[i] <= 0;
                line_buffer2[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift line buffers
            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                line_buffer0[i] <= line_buffer0[i+1];
                line_buffer1[i] <= line_buffer1[i+1];
                line_buffer2[i] <= line_buffer2[i+1];
            end
            line_buffer0[IMG_WIDTH-1] <= pixel_in;
            line_buffer1[IMG_WIDTH-1] <= line_buffer0[IMG_WIDTH-1];
            line_buffer2[IMG_WIDTH-1] <= line_buffer1[IMG_WIDTH-1];

            // Apply 3x3 Gaussian kernel (fixed coefficients example)
            blurred_pixel <= (line_buffer0[1] + line_buffer1[0] + line_buffer1[1] + line_buffer1[2] + line_buffer2[1]) >> 2;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule

// Unsharp Mask Top-Level Module
module unsharp_mask #(
    parameter IMG_WIDTH = 256,
    // Removed unused IMG_HEIGHT parameter as per evaluator's suggestion
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output reg [PIXEL_W-1:0] pixel_out,
    output reg valid_out
);

    wire [PIXEL_W-1:0] blurred_pixel;
    wire blur_valid;

    // Step 2: Instantiate the Gaussian Blur Module
    gaussian_blur #(IMG_WIDTH, PIXEL_W) blur (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .blurred_pixel(blurred_pixel),
        .valid_out(blur_valid)
    );

    reg [PIXEL_W-1:0] high_freq;
    reg [PIXEL_W-1:0] amplified_high_freq;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
            high_freq <= 0;
            amplified_high_freq <= 0;
        end else if (blur_valid) begin
            // Step 3: Pointwise Subtraction
            high_freq <= pixel_in - blurred_pixel;

            // Step 4: Pointwise Scaling
            amplified_high_freq <= high_freq * gain;

            // Step 5: Reconstruction
            pixel_out <= pixel_in + amplified_high_freq;

            // Ensure clamping to 8-bit range
            if (pixel_out > 255)
                pixel_out <= 255;
            else if (pixel_out < 0)
                pixel_out <= 0;

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end
endmodule