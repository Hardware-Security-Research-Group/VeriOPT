// Define the module and its parameters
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

// Step 1: Define the module and its parameters
// Already implemented in the module definition

// Step 2: Implement the Stencil Stage (Gaussian Blur)
// Define a 3x3 Gaussian kernel with coefficients
parameter KERNEL_COEFFS = 16'd28; // 1*4 + 2*4 + 1*4 = 28 (normalized to 16 bits)
reg [PIXEL_W-1:0] blurred_pixel;
reg [PIXEL_W-1:0] line_buffer [0:2][0:2];

// Implement the line-buffer-based convolution
// Step 2: Load new pixels into the line buffer
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize line buffer with zeros
        for (int i = 0; i < 3; i++) begin
            for (int j = 0; j < 3; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
    end else begin
        // Shift line buffer to the right
        for (int i = 0; i < 3; i++) begin
            for (int j = 1; j < 3; j++) begin
                line_buffer[i][j] <= line_buffer[i][j-1];
            end
            // Load new pixel into line buffer
            if (i == 1) begin
                line_buffer[i][0] <= pixel_in;
            end else begin
                line_buffer[i][0] <= 0; // zero padding
            end
        end
        // Compute blurred pixel using Gaussian kernel
        // Step 2: Perform convolution
        blurred_pixel <= (line_buffer[0][0] + line_buffer[0][1]*2 + line_buffer[0][2] +
                          line_buffer[1][0]*2 + line_buffer[1][1]*4 + line_buffer[1][2]*2 +
                          line_buffer[2][0] + line_buffer[2][1]*2 + line_buffer[2][2]) / KERNEL_COEFFS;
    end
end

// Step 3: Implement the Pointwise Subtraction Stage
// Compute high-frequency pixel
reg [PIXEL_W-1:0] high_freq_pixel;
always @(posedge clk) begin
    high_freq_pixel <= pixel_in - blurred_pixel;
end

// Step 4: Implement the Pointwise Scaling Stage
// Compute scaled high-frequency pixel
reg [PIXEL_W-1:0] scaled_high_freq_pixel;
always @(posedge clk) begin
    scaled_high_freq_pixel <= high_freq_pixel * gain;
end

// Step 5: Implement the Reconstruction Stage
// Compute sharpened pixel
reg [PIXEL_W-1:0] sharpened_pixel;
always @(posedge clk) begin
    sharpened_pixel <= pixel_in + scaled_high_freq_pixel;
    // Clamp pixel value to 8-bit range [0, 255]
    if (sharpened_pixel > 255) begin
        sharpened_pixel <= 255;
    end else if (sharpened_pixel < 0) begin
        sharpened_pixel <= 0;
    end
end

// Step 6: Implement Handshaking and Pipelining
// Handshaking signals
reg valid_blurred;
reg valid_high_freq;
reg valid_scaled_high_freq;
reg valid_sharpened;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_blurred <= 0;
        valid_high_freq <= 0;
        valid_scaled_high_freq <= 0;
        valid_sharpened <= 0;
    end else begin
        valid_blurred <= valid_in;
        valid_high_freq <= valid_blurred;
        valid_scaled_high_freq <= valid_high_freq;
        valid_sharpened <= valid_scaled_high_freq;
    end
end

// Step 7: Implement Pixel Clamping and Saturation
// Already implemented in the reconstruction stage

// Step 8: Implement Optional Extensions (if desired)
// Tunable Gaussian coefficients
//reg [15:0] kernel_coeffs;
//assign KERNEL_COEFFS = kernel_coeffs;

// Support for multi-channel images
//reg [2:0] channel;
//always @(posedge clk) begin
//    case (channel)
//        3'b001: begin
//            // Process red channel
//        end
//        3'b010: begin
//            // Process green channel
//        end
//        3'b100: begin
//            // Process blue channel
//        end
//    endcase
//end

// Output assignment
assign pixel_out = sharpened_pixel;
assign valid_out = valid_sharpened;

endmodule