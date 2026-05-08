// Step 1: Define the Module and Parameters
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
    output [PIXEL_W-1:0] pixel_out,
    output valid_out
);

// Step 2: Implement the Gaussian Blur (Stencil Stage)
reg [PIXEL_W-1:0] line_buffer[2:0][IMG_WIDTH-1:0];
reg [PIXEL_W-1:0] blurred_pixel;
reg [PIXEL_W-1:0] gaussian_kernel[2:0][2:0];
always @(posedge clk) begin
    // Initialize Gaussian kernel
    gaussian_kernel[0][0] <= 1;
    gaussian_kernel[0][1] <= 2;
    gaussian_kernel[0][2] <= 1;
    gaussian_kernel[1][0] <= 2;
    gaussian_kernel[1][1] <= 4;
    gaussian_kernel[1][2] <= 2;
    gaussian_kernel[2][0] <= 1;
    gaussian_kernel[2][1] <= 2;
    gaussian_kernel[2][2] <= 1;
end

// Step 2: Implement the Gaussian Blur (Stencil Stage)
always @(posedge clk) begin
    // Shift line buffer
    for (int i = 0; i < IMG_WIDTH-1; i++) begin
        line_buffer[0][i] <= line_buffer[0][i+1];
        line_buffer[1][i] <= line_buffer[1][i+1];
        line_buffer[2][i] <= line_buffer[2][i+1];
    end
    // Load new pixel into line buffer
    line_buffer[0][IMG_WIDTH-1] <= pixel_in;
    line_buffer[1][IMG_WIDTH-1] <= pixel_in;
    line_buffer[2][IMG_WIDTH-1] <= pixel_in;
    // Compute blurred pixel
    blurred_pixel <= (gaussian_kernel[0][0]*line_buffer[0][IMG_WIDTH-1] +
                     gaussian_kernel[0][1]*line_buffer[1][IMG_WIDTH-1] +
                     gaussian_kernel[0][2]*line_buffer[2][IMG_WIDTH-1] +
                     gaussian_kernel[1][0]*line_buffer[0][IMG_WIDTH-1] +
                     gaussian_kernel[1][1]*line_buffer[1][IMG_WIDTH-1] +
                     gaussian_kernel[1][2]*line_buffer[2][IMG_WIDTH-1] +
                     gaussian_kernel[2][0]*line_buffer[0][IMG_WIDTH-1] +
                     gaussian_kernel[2][1]*line_buffer[1][IMG_WIDTH-1] +
                     gaussian_kernel[2][2]*line_buffer[2][IMG_WIDTH-1]) / 16;
end

// Step 3: Compute High-Frequency Image (Pointwise Subtraction)
reg [PIXEL_W-1:0] high_frequency_pixel;
always @(posedge clk) begin
    // Compute high-frequency pixel
    high_frequency_pixel <= pixel_in - blurred_pixel;
end

// Step 4: Scale High-Frequency Component (Pointwise Scaling)
reg [PIXEL_W-1:0] scaled_high_frequency_pixel;
always @(posedge clk) begin
    // Scale high-frequency pixel
    scaled_high_frequency_pixel <= high_frequency_pixel * gain;
end

// Step 5: Reconstruct the Sharpened Image (Reconstruction)
reg [PIXEL_W-1:0] sharpened_pixel;
always @(posedge clk) begin
    // Reconstruct sharpened pixel
    sharpened_pixel <= pixel_in + scaled_high_frequency_pixel;
    // Clamp or saturate output to 8-bit range [0, 255]
    if (sharpened_pixel > 255) begin
        sharpened_pixel <= 255;
    end else if (sharpened_pixel < 0) begin
        sharpened_pixel <= 0;
    end
end

// Step 6: Implement Handshaking and Pipelining
reg valid_out_reg;
always @(posedge clk) begin
    // Handshaking
    valid_out_reg <= valid_in;
end
assign valid_out = valid_out_reg;

// Step 7: Implement Zero-Padding
// Not necessary in this implementation

// Step 8: Optional Extensions
// Not implemented in this version

// Output
assign pixel_out = sharpened_pixel;

endmodule