// Define the gaussian_blur module at the top level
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
    // Implementation of gaussian_blur module
    reg [PIXEL_W-1:0] pixel_buffer [0:2];
    reg [PIXEL_W-1:0] blurred_pixel_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            blurred_pixel_reg <= 'd0;
        end else begin
            // Fix: calculate the blurred pixel value using a simple average filter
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
endmodule

// Define the pointwise_subtraction module at the top level
module pointwise_subtraction #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    input [PIXEL_W-1:0] blurred_pixel,
    output [PIXEL_W-1:0] high_freq_pixel
);
    // Fix: calculate the high-frequency pixel value by subtracting the blurred pixel value from the original pixel value
    assign high_freq_pixel = pixel_in - blurred_pixel;
endmodule

// Define the pointwise_scaling module at the top level
module pointwise_scaling #(
    parameter PIXEL_W = 8,
    parameter GAIN_W = 8
) (
    input [PIXEL_W-1:0] high_freq_pixel,
    input [GAIN_W-1:0] gain,
    output [PIXEL_W-1:0] scaled_high_freq_pixel
);
    // Fix: calculate the scaled high-frequency pixel value by multiplying the high-frequency pixel value with the gain factor
    assign scaled_high_freq_pixel = high_freq_pixel * gain;
endmodule

// Define the reconstruction module at the top level
module reconstruction #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    input [PIXEL_W-1:0] scaled_high_freq_pixel,
    output [PIXEL_W-1:0] reconstructed_pixel
);
    // Fix: calculate the reconstructed pixel value by adding the scaled high-frequency pixel value to the original pixel value
    assign reconstructed_pixel = pixel_in + scaled_high_freq_pixel;
endmodule

// Define the pixel_clamping module at the top level
module pixel_clamping #(
    parameter PIXEL_W = 8
) (
    input [PIXEL_W-1:0] pixel_in,
    output [PIXEL_W-1:0] clamped_pixel
);
    // Fix: clamp the pixel value to the range [0, 255]
    assign clamped_pixel = (pixel_in > 255) ? 255 : (pixel_in < 0) ? 0 : pixel_in;
endmodule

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
    output [PIXEL_W-1:0] pixel_out,
    output valid_out
);
    // Fix: instantiate the helper modules
    wire [PIXEL_W-1:0] blurred_pixel;
    wire [PIXEL_W-1:0] high_freq_pixel;
    wire [PIXEL_W-1:0] scaled_high_freq_pixel;
    wire [PIXEL_W-1:0] reconstructed_pixel;

    gaussian_blur gaussian_blur_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .blurred_pixel(blurred_pixel)
    );

    pointwise_subtraction pointwise_subtraction_inst (
        .pixel_in(pixel_in),
        .blurred_pixel(blurred_pixel),
        .high_freq_pixel(high_freq_pixel)
    );

    pointwise_scaling pointwise_scaling_inst (
        .high_freq_pixel(high_freq_pixel),
        .gain(gain),
        .scaled_high_freq_pixel(scaled_high_freq_pixel)
    );

    reconstruction reconstruction_inst (
        .pixel_in(pixel_in),
        .scaled_high_freq_pixel(scaled_high_freq_pixel),
        .reconstructed_pixel(reconstructed_pixel)
    );

    pixel_clamping pixel_clamping_inst (
        .pixel_in(reconstructed_pixel),
        .clamped_pixel(pixel_out)
    );

    // Fix: assign the valid_out signal
    assign valid_out = valid_in;
endmodule