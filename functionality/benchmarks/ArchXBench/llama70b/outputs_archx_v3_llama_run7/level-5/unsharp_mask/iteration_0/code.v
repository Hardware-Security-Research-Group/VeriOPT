// Module: unsharp_mask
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

// Step 1: Define the Gaussian blur kernel coefficients
// Define the kernel coefficients as an array
reg [PIXEL_W-1:0] kernel_coefficients[0:8];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize the kernel coefficients
        kernel_coefficients[0] <= 9'd1;
        kernel_coefficients[1] <= 9'd2;
        kernel_coefficients[2] <= 9'd1;
        kernel_coefficients[3] <= 9'd2;
        kernel_coefficients[4] <= 9'd4;
        kernel_coefficients[5] <= 9'd2;
        kernel_coefficients[6] <= 9'd1;
        kernel_coefficients[7] <= 9'd2;
        kernel_coefficients[8] <= 9'd1;
    end else begin
        // Do nothing
    end
end

// Step 2: Design the Stencil Stage (Gaussian Blur)
// Implement the Gaussian blur using a line-buffer-based convolution approach
reg [PIXEL_W-1:0] line_buffer[0:255];
reg [PIXEL_W-1:0] blurred_pixel;
always @(posedge clk) begin
    // Shift the line buffer
    for (int i = 255; i > 0; i--) begin
        line_buffer[i] <= line_buffer[i-1];
    end
    line_buffer[0] <= pixel_in;
    
    // Compute the blurred pixel
    blurred_pixel <= 0;
    for (int i = 0; i < 3; i++) begin
        for (int j = 0; j < 3; j++) begin
            blurred_pixel <= blurred_pixel + (line_buffer[i*86+j] * kernel_coefficients[i*3+j]);
        end
    end
end

// Step 3: Design the Pointwise Subtraction Stage
// Implement the pointwise subtraction module
reg [PIXEL_W-1:0] high_frequency_pixel;
reg valid_high_frequency_pixel;
always @(posedge clk) begin
    high_frequency_pixel <= pixel_in - blurred_pixel;
    valid_high_frequency_pixel <= valid_in;
end

// Step 4: Design the Pointwise Scaling Stage
// Implement the pointwise scaling module
reg [PIXEL_W-1:0] scaled_high_frequency_pixel;
reg valid_scaled_high_frequency_pixel;
always @(posedge clk) begin
    scaled_high_frequency_pixel <= high_frequency_pixel * gain;
    valid_scaled_high_frequency_pixel <= valid_high_frequency_pixel;
end

// Step 5: Design the Reconstruction Stage
// Implement the reconstruction module
reg [PIXEL_W-1:0] reconstructed_pixel;
reg valid_reconstructed_pixel;
always @(posedge clk) begin
    reconstructed_pixel <= pixel_in + scaled_high_frequency_pixel;
    valid_reconstructed_pixel <= valid_scaled_high_frequency_pixel;
end

// Step 6: Implement the Pipeline and Handshaking
// Implement the pipeline and handshaking mechanism between the stages
reg valid_blurred_pixel;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_blurred_pixel <= 0;
    end else begin
        valid_blurred_pixel <= valid_in;
    end
end

// Step 7: Implement Pixel Clamping and Saturation
// Implement pixel clamping and saturation
reg [PIXEL_W-1:0] clamped_reconstructed_pixel;
always @(posedge clk) begin
    if (reconstructed_pixel > 255) begin
        clamped_reconstructed_pixel <= 255;
    end else if (reconstructed_pixel < 0) begin
        clamped_reconstructed_pixel <= 0;
    end else begin
        clamped_reconstructed_pixel <= reconstructed_pixel;
    end
end

// Assign the output signals
assign pixel_out = clamped_reconstructed_pixel;
assign valid_out = valid_reconstructed_pixel;

endmodule

// Module: line_buffer
module line_buffer #(
    parameter DEPTH = 256
) (
    input clk,
    input rst,
    input [8-1:0] pixel_in,
    output [8-1:0] pixel_out
);

reg [8-1:0] buffer[0:DEPTH-1];
reg [8-1:0] pixel_out_reg;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < DEPTH; i++) begin
            buffer[i] <= 0;
        end
        pixel_out_reg <= 0;
    end else begin
        for (int i = DEPTH-1; i > 0; i--) begin
            buffer[i] <= buffer[i-1];
        end
        buffer[0] <= pixel_in;
        pixel_out_reg <= buffer[DEPTH-1];
    end
end

assign pixel_out = pixel_out_reg;

endmodule