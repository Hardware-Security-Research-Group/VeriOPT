`timescale 1ns/1ns

// Helper module for Gaussian blur using a 3x3 kernel
module gaussian_blur #(
    parameter PIXEL_W = 8,
    parameter KERNEL_SIZE = 3
) (
    input clk,
    input rst,
    input valid_in,
    input [PIXEL_W-1:0] pixel_in,
    output reg valid_out,
    output reg [PIXEL_W-1:0] blur_pixel
);

    // Gaussian coefficients for 3x3 kernel, can be parameterized
    reg [3:0] gaussian_coeff [0:8];
    initial begin
        // Example coefficients for a simple blur (not a true Gaussian)
        gaussian_coeff[0] = 1;
        gaussian_coeff[1] = 2;
        gaussian_coeff[2] = 1;
        gaussian_coeff[3] = 2;
        gaussian_coeff[4] = 4;
        gaussian_coeff[5] = 2;
        gaussian_coeff[6] = 1;
        gaussian_coeff[7] = 2;
        gaussian_coeff[8] = 1;
    end

    reg [PIXEL_W-1:0] line_buffer [0:KERNEL_SIZE-1][0:KERNEL_SIZE-1];
    integer i, j;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
            blur_pixel <= 0;
        end else if (valid_in) begin
            // Shift pixel data into line buffers
            for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin
                for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                    line_buffer[i][j] <= line_buffer[i+1][j];
                end
            end
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                line_buffer[KERNEL_SIZE-1][j] <= (j == 0) ? pixel_in : line_buffer[KERNEL_SIZE-1][j-1];
            end

            // Apply convolution
            blur_pixel <= 0;
            for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
                for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                    blur_pixel <= blur_pixel + (line_buffer[i][j] * gaussian_coeff[i * KERNEL_SIZE + j]);
                end
            end
            blur_pixel <= blur_pixel >> 4; // Normalize (example division)
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule

// Main module for Unsharp Mask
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

    wire [PIXEL_W-1:0] blur_pixel;
    wire valid_blur_out;
    
    // Instantiate Gaussian blur module
    gaussian_blur #(
        .PIXEL_W(PIXEL_W)
    ) blur_stage (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .pixel_in(pixel_in),
        .valid_out(valid_blur_out),
        .blur_pixel(blur_pixel)
    );

    reg [PIXEL_W:0] high_freq;
    reg [PIXEL_W+GAIN_W-1:0] scaled_high_freq;
    reg [PIXEL_W:0] sharpened_pixel;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
        end else if (valid_blur_out) begin
            // Compute high-frequency component
            high_freq <= pixel_in - blur_pixel;

            // Apply gain
            scaled_high_freq <= high_freq * gain;

            // Reconstruct the sharpened pixel
            sharpened_pixel <= pixel_in + (scaled_high_freq >> GAIN_W);

            // Clamp the result to 8-bit range
            if (sharpened_pixel[PIXEL_W]) begin
                pixel_out <= 8'h00;
            end else if (sharpened_pixel > 8'hFF) begin
                pixel_out <= 8'hFF;
            end else begin
                pixel_out <= sharpened_pixel[PIXEL_W-1:0];
            end

            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule