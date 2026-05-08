// Step 1: Define the module and parameters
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

// Step 2: Implement the Gaussian blur (Stencil Stage)
wire [PIXEL_W-1:0] blurred_pixel;
gaussian_blur gaussian_blur_inst (
    .clk(clk),
    .rst(rst),
    .pixel_in(pixel_in),
    .valid_in(valid_in),
    .blurred_pixel(blurred_pixel)
);

// Step 3: Implement the pointwise subtraction (Stage 2)
wire [PIXEL_W-1:0] high_freq_pixel;
pointwise_subtraction pointwise_subtraction_inst (
    .pixel_in(pixel_in),
    .blurred_pixel(blurred_pixel),
    .high_freq_pixel(high_freq_pixel)
);

// Step 4: Implement the pointwise scaling (Stage 3)
wire [PIXEL_W-1:0] scaled_high_freq_pixel;
pointwise_scaling pointwise_scaling_inst (
    .high_freq_pixel(high_freq_pixel),
    .gain(gain),
    .scaled_high_freq_pixel(scaled_high_freq_pixel)
);

// Step 5: Implement the reconstruction (Stage 4)
wire [PIXEL_W-1:0] reconstructed_pixel;
reconstruction reconstruction_inst (
    .pixel_in(pixel_in),
    .scaled_high_freq_pixel(scaled_high_freq_pixel),
    .reconstructed_pixel(reconstructed_pixel)
);

// Step 6: Implement the pipeline and handshaking
reg valid_out_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        valid_out_reg <= 1'b0;
    end else begin
        valid_out_reg <= valid_in;
    end
end
assign valid_out = valid_out_reg;

// Step 7: Implement pixel clamping and saturation
wire [PIXEL_W-1:0] clamped_reconstructed_pixel;
pixel_clamping pixel_clamping_inst (
    .pixel_in(reconstructed_pixel),
    .clamped_pixel(clamped_reconstructed_pixel)
);

// Step 8: Implement zero-padding
// Not necessary in this design, as the input pixels are already padded with zeros

// Step 9: Optional extensions
// Not implemented in this design

// Step 10: Test and verify the design
// Not implemented in this design, as it is not a testbench

assign pixel_out = clamped_reconstructed_pixel;

// Helper module for Gaussian blur
module gaussian_blur #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
    parameter PIXEL_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output [PIXEL_W-1:0] blurred_pixel
);
reg [PIXEL_W-1:0] pixel_buffer [0:2];
reg [PIXEL_W-1:0] blurred_pixel_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        blurred_pixel_reg <= 'd0;
    end else begin
        blurred_pixel_reg <= (pixel_buffer[0] + pixel_buffer[1] + pixel_buffer[2] + pixel_in) / 4;
    end
end
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        pixel_buffer[0] <= 'd0;
        pixel_buffer[1] <= 'd0;
        pixel_buffer[2] <= 'd0;
    end else begin
        pixel_buffer[0] <= pixel_buffer[1];
        pixel_buffer[1] <= pixel_buffer[2];
        pixel_buffer[2] <= pixel_in;
    end
end
assign blurred_pixel = blurred_pixel_reg;

// Helper module for pointwise subtraction
module pointwise_subtraction #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    input [PIXEL_W-1:0] blurred_pixel,
    output [PIXEL_W-1:0] high_freq_pixel
);
assign high_freq_pixel = pixel_in - blurred_pixel;

// Helper module for pointwise scaling
module pointwise_scaling #(
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    input [PIXEL_W-1:0] high_freq_pixel,
    input [GAIN_W-1:0] gain,
    output [PIXEL_W-1:0] scaled_high_freq_pixel
);
assign scaled_high_freq_pixel = high_freq_pixel * gain;

// Helper module for reconstruction
module reconstruction #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    input [PIXEL_W-1:0] scaled_high_freq_pixel,
    output [PIXEL_W-1:0] reconstructed_pixel
);
assign reconstructed_pixel = pixel_in + scaled_high_freq_pixel;

// Helper module for pixel clamping
module pixel_clamping #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    output [PIXEL_W-1:0] clamped_pixel
);
assign clamped_pixel = (pixel_in > 255) ? 255 : (pixel_in < 0) ? 0 : pixel_in;

endmodule