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

// Declare wires and registers for intermediate stages
reg [PIXEL_W-1:0] blurred_pixel;
reg [PIXEL_W-1:0] high_freq_pixel;
reg [PIXEL_W+GAIN_W-1:0] scaled_high_freq_pixel;
reg [PIXEL_W-1:0] reconstructed_pixel;

// Declare valid signals for each stage
reg valid_blur, valid_high_freq, valid_scaled, valid_reconstruct;

// Line buffer for storing image rows
reg [PIXEL_W-1:0] line_buffer[0:KERNEL_SIZE-1][0:IMG_WIDTH-1];

// Stage 1: Gaussian Blur (Stencil Stage)
gaussian_blur #(
    .PIXEL_W(PIXEL_W),
    .KERNEL_SIZE(KERNEL_SIZE)
) blur_stage (
    .clk(clk),
    .rst(rst),
    .pixel_in(pixel_in),
    .valid_in(valid_in),
    .blurred_pixel(blurred_pixel),
    .valid_out(valid_blur)
);

// Stage 2: Pointwise Subtraction (High-Frequency Computation)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        high_freq_pixel <= 0;
        valid_high_freq <= 0;
    end else if (valid_blur) begin
        high_freq_pixel <= pixel_in - blurred_pixel; // Subtract blurred from original
        valid_high_freq <= valid_blur;
    end
end

// Stage 3: Gain Application (Scaling)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        scaled_high_freq_pixel <= 0;
        valid_scaled <= 0;
    end else if (valid_high_freq) begin
        scaled_high_freq_pixel <= high_freq_pixel * gain; // Multiply by gain
        valid_scaled <= valid_high_freq;
    end
end

// Stage 4: Reconstruction
always @(posedge clk or posedge rst) begin
    if (rst) begin
        reconstructed_pixel <= 0;
        valid_reconstruct <= 0;
    end else if (valid_scaled) begin
        reconstructed_pixel <= pixel_in + scaled_high_freq_pixel[PIXEL_W-1:0]; // Add scaled high freq to original
        valid_reconstruct <= valid_scaled;
    end
end

// Output Logic with Clamping
always @(posedge clk or posedge rst) begin
    if (rst) begin
        pixel_out <= 0;
        valid_out <= 0;
    end else if (valid_reconstruct) begin
        pixel_out <= (reconstructed_pixel > 255) ? 8'd255 : reconstructed_pixel[7:0]; // Clamp to 8-bit range
        valid_out <= valid_reconstruct;
    end
end

endmodule

// Gaussian Blur Module
module gaussian_blur #(
    parameter PIXEL_W = 8,
    parameter KERNEL_SIZE = 3
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] blurred_pixel,
    output reg valid_out
);

// Corrected: Assigning values to the localparam with proper syntax
localparam [3:0] GAUSSIAN_COEFF[0:KERNEL_SIZE-1][0:KERNEL_SIZE-1] = '{
    '{4'd1, 4'd2, 4'd1},
    '{4'd2, 4'd4, 4'd2},
    '{4'd1, 4'd2, 4'd1}
};

// Line buffer for storing pixels
reg [PIXEL_W-1:0] line_buffer[0:KERNEL_SIZE-1][0:IMG_WIDTH-1];
integer i, j;
reg [15:0] sum; // Accumulator for convolution

always @(posedge clk or posedge rst) begin
    if (rst) begin
        blurred_pixel <= 0;
        valid_out <= 0;
    end else if (valid_in) begin
        // Shift the line buffer and insert the new pixel
        for (i = 0; i < KERNEL_SIZE-1; i = i + 1) begin
            for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                line_buffer[i][j] <= line_buffer[i+1][j];
            end
        end
        line_buffer[KERNEL_SIZE-1][0] <= pixel_in;

        // Convolution operation
        sum = 0;
        for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
            for (j = 0; j < KERNEL_SIZE; j = j + 1) begin
                sum = sum + line_buffer[i][j] * GAUSSIAN_COEFF[i][j];
            end
        end

        blurred_pixel <= sum >> 4; // Normalize the sum
        valid_out <= 1;
    end else begin
        valid_out <= 0;
    end
end

endmodule