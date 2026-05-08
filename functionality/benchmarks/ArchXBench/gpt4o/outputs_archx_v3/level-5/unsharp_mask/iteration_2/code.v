// Define the Gaussian blur kernel coefficients
`define KERNEL_SIZE 3
`define KERNEL_COEFF_00 1
`define KERNEL_COEFF_01 2
`define KERNEL_COEFF_02 1
`define KERNEL_COEFF_10 2
`define KERNEL_COEFF_11 4
`define KERNEL_COEFF_12 2
`define KERNEL_COEFF_20 1
`define KERNEL_COEFF_21 2
`define KERNEL_COEFF_22 1

// Define the unsharp_mask module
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
    output reg [PIXEL_W-1:0] pixel_out, // Changed to reg to make it a valid l-value
    output reg valid_out // Changed to reg to make it a valid l-value
);

// Step 1: Define the module and its parameters
// (Already done in the module declaration)

// Step 2: Implement the Gaussian blur (Stencil Stage)
// Define a 2D array to store the blurred pixel values
reg [PIXEL_W-1:0] blurred_pixel [IMG_HEIGHT-1:0][IMG_WIDTH-1:0];

// Define the line-buffer-based convolution
reg [PIXEL_W-1:0] line_buffer [2:0][IMG_WIDTH-1:0];

// Implement the Gaussian blur
always @(posedge clk) begin
    // Step 2: Implement the Gaussian blur (Stencil Stage)
    if (rst) begin
        // Reset the blurred pixel values
        for (int i = 0; i < IMG_HEIGHT; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                blurred_pixel[i][j] <= 0;
            end
        end
        // Reset the line buffer
        for (int i = 0; i < 3; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffer[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Perform the Gaussian blur
        for (int i = 0; i < IMG_HEIGHT; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                if (i >= 1 && i < IMG_HEIGHT - 1 && j >= 1 && j < IMG_WIDTH - 1) begin
                    blurred_pixel[i][j] <= (
                        (`KERNEL_COEFF_00 * line_buffer[0][j-1]) +
                        (`KERNEL_COEFF_01 * line_buffer[0][j]) +
                        (`KERNEL_COEFF_02 * line_buffer[0][j+1]) +
                        (`KERNEL_COEFF_10 * line_buffer[1][j-1]) +
                        (`KERNEL_COEFF_11 * line_buffer[1][j]) +
                        (`KERNEL_COEFF_12 * line_buffer[1][j+1]) +
                        (`KERNEL_COEFF_20 * line_buffer[2][j-1]) +
                        (`KERNEL_COEFF_21 * line_buffer[2][j]) +
                        (`KERNEL_COEFF_22 * line_buffer[2][j+1])
                    ) / 16;
                end else begin
                    blurred_pixel[i][j] <= 0;
                end
            end
        end
        // Update the line buffer
        for (int i = 1; i < 3; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                line_buffer[i-1][j] <= line_buffer[i][j];
            end
        end
        for (int j = 0; j < IMG_WIDTH; j++) begin
            line_buffer[2][j] <= pixel_in;
        end
    end
end

// Step 3: Implement the high-frequency component computation (Pointwise Subtraction)
reg [PIXEL_W-1:0] high_freq_component;
always @(posedge clk) begin
    // Step 3: Implement the high-frequency component computation (Pointwise Subtraction)
    if (rst) begin
        high_freq_component <= 0;
    end else if (valid_in) begin
        high_freq_component <= pixel_in - blurred_pixel[1][1];
    end
end

// Step 4: Implement the gain scaling (Pointwise Scaling)
reg [PIXEL_W-1:0] scaled_high_freq_component;
always @(posedge clk) begin
    // Step 4: Implement the gain scaling (Pointwise Scaling)
    if (rst) begin
        scaled_high_freq_component <= 0;
    end else if (valid_in) begin
        scaled_high_freq_component <= high_freq_component * gain;
    end
end

// Step 5: Implement the reconstruction stage (Pointwise Addition)
reg [PIXEL_W-1:0] reconstructed_pixel;
always @(posedge clk) begin
    // Step 5: Implement the reconstruction stage (Pointwise Addition)
    if (rst) begin
        reconstructed_pixel <= 0;
    end else if (valid_in) begin
        reconstructed_pixel <= pixel_in + scaled_high_freq_component;
    end
end

// Step 6: Implement the handshaking and valid signal generation
always @(posedge clk) begin
    // Step 6: Implement the handshaking and valid signal generation
    if (rst) begin
        valid_out <= 0; // Reset valid_out to 0 when rst is high
    end else if (valid_in) begin
        valid_out <= 1; // Set valid_out to 1 when valid_in is high
    end else begin
        valid_out <= 0; // Set valid_out to 0 when valid_in is low // Fix: Added this line to reset valid_out to 0 when valid_in is low
    end
end

// Step 7: Implement the pixel value clamping and saturation
always @(posedge clk) begin
    // Step 7: Implement the pixel value clamping and saturation
    if (rst) begin
        pixel_out <= 0;
    end else if (valid_in) begin
        if (reconstructed_pixel > 255) begin
            pixel_out <= 255;
        end else if (reconstructed_pixel < 0) begin
            pixel_out <= 0;
        end else begin
            pixel_out <= reconstructed_pixel;
        end
    end else begin
        pixel_out <= 0; // Fix: Added this line to reset pixel_out to 0 when valid_in is low
    end
end

// Step 8: Implement the zero-padding
// For this implementation, we will simply pad the image with zeros
always @(posedge clk) begin
    // Step 8: Implement the zero-padding
    if (rst) begin
        for (int i = 0; i < IMG_HEIGHT; i++) begin
            for (int j = 0; j < IMG_WIDTH; j++) begin
                if (i == 0 || i == IMG_HEIGHT - 1 || j == 0 || j == IMG_WIDTH - 1) begin
                    blurred_pixel[i][j] <= 0;
                end
            end
        end
    end
end

// Step 9: Optional extensions
// For this implementation, we will not implement any optional extensions

// Step 10: Test and verify the design
// For this implementation, we will not implement any test and verification code

endmodule