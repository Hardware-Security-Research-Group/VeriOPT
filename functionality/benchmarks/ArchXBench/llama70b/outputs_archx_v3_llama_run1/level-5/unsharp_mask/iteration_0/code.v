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

// Step 2: Implement the Gaussian Blur Stage (Stencil Stage)
reg [PIXEL_W-1:0] blur_kernel [2:0][2:0]; // 3x3 Gaussian blur kernel
reg [PIXEL_W-1:0] pixel_buffer [2:0][IMG_WIDTH-1:0]; // Line buffer for convolution
reg [PIXEL_W-1:0] blurred_pixel; // Blurred pixel output

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize blur kernel coefficients
        blur_kernel[0][0] <= 1;
        blur_kernel[0][1] <= 2;
        blur_kernel[0][2] <= 1;
        blur_kernel[1][0] <= 2;
        blur_kernel[1][1] <= 4;
        blur_kernel[1][2] <= 2;
        blur_kernel[2][0] <= 1;
        blur_kernel[2][1] <= 2;
        blur_kernel[2][2] <= 1;
    end else begin
        // Perform convolution using line buffer
        if (valid_in) begin
            pixel_buffer[0][0] <= pixel_in;
            for (int i = 1; i < IMG_WIDTH; i++) begin
                pixel_buffer[0][i] <= pixel_buffer[0][i-1];
            end
            for (int i = 0; i < 2; i++) begin
                for (int j = 0; j < IMG_WIDTH; j++) begin
                    pixel_buffer[i+1][j] <= pixel_buffer[i][j];
                end
            end
        end
        // Calculate blurred pixel
        blurred_pixel <= (pixel_buffer[0][0] * blur_kernel[0][0] +
                          pixel_buffer[0][1] * blur_kernel[0][1] +
                          pixel_buffer[0][2] * blur_kernel[0][2] +
                          pixel_buffer[1][0] * blur_kernel[1][0] +
                          pixel_buffer[1][1] * blur_kernel[1][1] +
                          pixel_buffer[1][2] * blur_kernel[1][2] +
                          pixel_buffer[2][0] * blur_kernel[2][0] +
                          pixel_buffer[2][1] * blur_kernel[2][1] +
                          pixel_buffer[2][2] * blur_kernel[2][2]) / 16;
    end
end

// Step 3: Implement the Pointwise Subtraction Stage
reg [PIXEL_W-1:0] high_freq_pixel; // High-frequency pixel output

always @(posedge clk) begin
    // Calculate high-frequency pixel
    high_freq_pixel <= pixel_in - blurred_pixel;
end

// Step 4: Implement the Pointwise Scaling Stage
reg [PIXEL_W-1:0] scaled_high_freq_pixel; // Scaled high-frequency pixel output

always @(posedge clk) begin
    // Calculate scaled high-frequency pixel
    scaled_high_freq_pixel <= high_freq_pixel * gain;
end

// Step 5: Implement the Reconstruction Stage
reg [PIXEL_W-1:0] reconstructed_pixel; // Reconstructed pixel output

always @(posedge clk) begin
    // Calculate reconstructed pixel
    reconstructed_pixel <= pixel_in + scaled_high_freq_pixel;
end

// Step 6: Implement Pixel Clamping and Saturation
reg [PIXEL_W-1:0] clamped_pixel; // Clamped pixel output

always @(posedge clk) begin
    // Clamp pixel value to 8-bit range [0, 255]
    if (reconstructed_pixel > 255) begin
        clamped_pixel <= 255;
    end else if (reconstructed_pixel < 0) begin
        clamped_pixel <= 0;
    end else begin
        clamped_pixel <= reconstructed_pixel;
    end
end

// Step 7: Implement Handshaking and Pipelining
reg valid_out_reg; // Valid output register

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_reg <= 0;
    end else begin
        valid_out_reg <= valid_in;
    end
end

assign valid_out = valid_out_reg;

// Step 8: Implement Zero-Padding
// Not required in this implementation

// Step 9: Optional Extensions
// Not implemented in this version

// Step 10: Output
assign pixel_out = clamped_pixel;

endmodule