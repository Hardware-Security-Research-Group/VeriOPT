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
// Define the Gaussian kernel coefficients
parameter KERNEL_COEFF_0 = 1/16;
parameter KERNEL_COEFF_1 = 1/8;
parameter KERNEL_COEFF_2 = 1/16;
parameter KERNEL_COEFF_3 = 1/8;
parameter KERNEL_COEFF_4 = 1/4;
parameter KERNEL_COEFF_5 = 1/8;
parameter KERNEL_COEFF_6 = 1/16;
parameter KERNEL_COEFF_7 = 1/8;
parameter KERNEL_COEFF_8 = 1/16;

// Define the line buffer
reg [PIXEL_W-1:0] line_buffer [2:0];

// Convolution operation
reg [PIXEL_W-1:0] blurred_pixel;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize line buffer
        line_buffer[0] <= 0;
        line_buffer[1] <= 0;
        line_buffer[2] <= 0;
    end else if (valid_in) begin
        // Shift line buffer
        line_buffer[0] <= line_buffer[1];
        line_buffer[1] <= line_buffer[2];
        line_buffer[2] <= pixel_in;
        
        // Compute blurred pixel
        blurred_pixel <= (line_buffer[0] * KERNEL_COEFF_0) +
                         (line_buffer[1] * KERNEL_COEFF_1) +
                         (line_buffer[2] * KERNEL_COEFF_2) +
                         (pixel_in * KERNEL_COEFF_4) +
                         (line_buffer[1] * KERNEL_COEFF_5) +
                         (line_buffer[0] * KERNEL_COEFF_6) +
                         (line_buffer[2] * KERNEL_COEFF_7) +
                         (line_buffer[1] * KERNEL_COEFF_8);
    end
end

// Step 3: Implement the Pointwise Subtraction (Stage 2)
reg [PIXEL_W-1:0] high_frequency_pixel;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        high_frequency_pixel <= 0;
    end else if (valid_in) begin
        // Compute high-frequency pixel
        high_frequency_pixel <= pixel_in - blurred_pixel;
    end
end

// Step 4: Implement the Pointwise Scaling (Stage 3)
reg [PIXEL_W-1:0] scaled_high_frequency_pixel;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        scaled_high_frequency_pixel <= 0;
    end else if (valid_in) begin
        // Scale high-frequency pixel
        scaled_high_frequency_pixel <= high_frequency_pixel * gain;
    end
end

// Step 5: Implement the Reconstruction (Stage 4)
reg [PIXEL_W-1:0] reconstructed_pixel;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        reconstructed_pixel <= 0;
    end else if (valid_in) begin
        // Reconstruct pixel
        reconstructed_pixel <= pixel_in + scaled_high_frequency_pixel;
    end
end

// Step 6: Implement Pixel Clamping and Saturation
reg [PIXEL_W-1:0] clamped_reconstructed_pixel;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        clamped_reconstructed_pixel <= 0;
    end else if (valid_in) begin
        // Clamp and saturate reconstructed pixel
        if (reconstructed_pixel > (1 << PIXEL_W) - 1) begin
            clamped_reconstructed_pixel <= (1 << PIXEL_W) - 1;
        end else if (reconstructed_pixel < 0) begin
            clamped_reconstructed_pixel <= 0;
        end else begin
            clamped_reconstructed_pixel <= reconstructed_pixel;
        end
    end
end

// Step 7: Implement Pipeline Stages with Handshaking
reg valid_out_int;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_int <= 0;
    end else if (valid_in) begin
        // Propagate valid signal
        valid_out_int <= 1;
    end else begin
        valid_out_int <= 0;
    end
end

// Assign output signals
assign pixel_out = clamped_reconstructed_pixel;
assign valid_out = valid_out_int;

endmodule