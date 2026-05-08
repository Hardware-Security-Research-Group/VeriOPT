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

    // Stage 1: Stencil Stage (Gaussian Blur using 3×3 Kernel)
    // Declare line buffers to store current and previous lines for 3x3 convolution
    reg [PIXEL_W-1:0] line_buffer_1 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buffer_2 [0:IMG_WIDTH-1];
    reg [9:0] h_count; // Horizontal counter for line buffers

    // Kernel coefficients for Gaussian blur
    localparam COEFF_00 = 1, COEFF_01 = 2, COEFF_02 = 1;
    localparam COEFF_10 = 2, COEFF_11 = 4, COEFF_12 = 2;
    localparam COEFF_20 = 1, COEFF_21 = 2, COEFF_22 = 1;
    
    reg [PIXEL_W+3:0] blurred_pixel; // Extra bits for overflow during convolution
    reg valid_blur;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_blur <= 0;
            h_count <= 0;
        end else if (valid_in) begin
            // Shift line buffers and load new pixel
            line_buffer_2[h_count] <= line_buffer_1[h_count];
            line_buffer_1[h_count] <= pixel_in;

            // Increment horizontal counter
            if (h_count < IMG_WIDTH - 1) begin
                h_count <= h_count + 1;
            end else begin
                h_count <= 0;
            end

            // Perform 3x3 Gaussian blur only when valid pixels are available
            if (h_count >= 2) begin
                blurred_pixel <= (
                    COEFF_00 * line_buffer_2[h_count-2] + COEFF_01 * line_buffer_2[h_count-1] + COEFF_02 * line_buffer_2[h_count] +
                    COEFF_10 * line_buffer_1[h_count-2] + COEFF_11 * line_buffer_1[h_count-1] + COEFF_12 * line_buffer_1[h_count] +
                    COEFF_20 * pixel_in + COEFF_21 * pixel_in + COEFF_22 * pixel_in
                ) >> 4; // Shift for divide by 16
                valid_blur <= 1;
            end else begin
                valid_blur <= 0;
            end
        end else begin
            valid_blur <= 0;
        end
    end

    // Stage 2: Pointwise Subtraction
    reg [PIXEL_W+3:0] high_freq; // Extra bits for subtraction result
    reg valid_high_freq;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_high_freq <= 0;
        end else if (valid_blur) begin
            // Compute high-frequency component
            high_freq <= pixel_in - blurred_pixel[PIXEL_W-1:0];
            valid_high_freq <= 1;
        end else begin
            valid_high_freq <= 0;
        end
    end

    // Stage 3: Pointwise Scaling
    reg [PIXEL_W+GAIN_W-1:0] scaled_high_freq; // Extra bits for scaling result
    reg valid_scaled;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_scaled <= 0;
        end else if (valid_high_freq) begin
            // Multiply high-frequency component by gain
            scaled_high_freq <= high_freq * gain;
            valid_scaled <= 1;
        end else begin
            valid_scaled <= 0;
        end
    end

    // Stage 4: Reconstruction
    reg [PIXEL_W+GAIN_W-1:0] sharpened_pixel_full; // Extra bits for addition result
    reg [PIXEL_W-1:0] sharpened_pixel; // Final clamped result
    reg valid_reconstruct;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_reconstruct <= 0;
        end else if (valid_scaled) begin
            // Add scaled high-frequency component to original
            sharpened_pixel_full <= pixel_in + scaled_high_freq[PIXEL_W-1:0];
            
            // Clamp to 8-bit range
            if (sharpened_pixel_full > 255) 
                sharpened_pixel <= 255;
            else 
                sharpened_pixel <= sharpened_pixel_full[PIXEL_W-1:0];
            
            valid_reconstruct <= 1;
        end else begin
            valid_reconstruct <= 0;
        end
    end

    // Output assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pixel_out <= 0;
            valid_out <= 0;
        end else begin
            pixel_out <= sharpened_pixel;
            valid_out <= valid_reconstruct;
        end
    end

endmodule