`timescale 1ns/1ns

// Gaussian Kernel Parameters
parameter KERNEL_SIZE = 3;
parameter KERNEL = 9'b001001001; // Example 3x3 kernel coefficients

// Module for line buffer to handle 3x3 windowing
module line_buffer #(
    parameter IMG_WIDTH = 256,
    parameter PIXEL_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] window [0:KERNEL_SIZE*KERNEL_SIZE-1]
);
    // Implementation of a 3x3 line buffer
    // This uses shift registers to create the required window
    reg [PIXEL_W-1:0] line_1 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_2 [0:IMG_WIDTH-1];

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_1[i] <= 0;
                line_2[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift lines
            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                line_1[i+1] <= line_1[i];
                line_2[i+1] <= line_2[i];
            end
            line_1[0] <= pixel_in;
            line_2[0] <= line_1[IMG_WIDTH-1];
            
            // Update window
            window[0] <= line_2[IMG_WIDTH-1];
            window[1] <= line_1[IMG_WIDTH-1];
            window[2] <= pixel_in;
            window[3] <= line_2[IMG_WIDTH-2];
            window[4] <= line_1[IMG_WIDTH-2];
            window[5] <= line_1[IMG_WIDTH-1];
            window[6] <= line_2[IMG_WIDTH-3];
            window[7] <= line_1[IMG_WIDTH-3];
            window[8] <= line_1[IMG_WIDTH-2];
        end
    end
endmodule

// Main unsharp mask module
module unsharp_mask #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [GAIN_W-1:0] gain,
    output reg [PIXEL_W-1:0] pixel_out,
    output reg valid_out
);

    // Declare wires for the line buffer
    wire [PIXEL_W-1:0] window [0:KERNEL_SIZE*KERNEL_SIZE-1];

    // Instantiate line buffer
    line_buffer #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W)
    ) lb (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .window(window)
    );

    // Registers to hold intermediate values
    reg [PIXEL_W+4:0] blurred_pixel; // Extra bits for intermediate precision
    reg signed [PIXEL_W+4:0] high_freq_pixel;
    reg [PIXEL_W+4:0] scaled_pixel;
    reg [PIXEL_W+4:0] sharpened_pixel;

    integer k;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            blurred_pixel <= 0;
            high_freq_pixel <= 0;
            scaled_pixel <= 0;
            sharpened_pixel <= 0;
            pixel_out <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Step 2: Gaussian blur using convolution
            blurred_pixel <= 0;
            for (k = 0; k < KERNEL_SIZE*KERNEL_SIZE; k = k + 1) begin
                blurred_pixel <= blurred_pixel + window[k] * KERNEL[k*3 +: 3];
            end

            // Step 3: Compute high-frequency components
            high_freq_pixel <= $signed({1'b0, pixel_in}) - blurred_pixel;

            // Step 4: Pointwise scaling
            scaled_pixel <= high_freq_pixel * gain;

            // Step 5: Reconstruction
            sharpened_pixel <= $signed({1'b0, pixel_in}) + scaled_pixel;

            // Output stage with clamping
            if (sharpened_pixel > 255)
                pixel_out <= 255;
            else if (sharpened_pixel < 0)
                pixel_out <= 0;
            else
                pixel_out <= sharpened_pixel[PIXEL_W-1:0];

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule