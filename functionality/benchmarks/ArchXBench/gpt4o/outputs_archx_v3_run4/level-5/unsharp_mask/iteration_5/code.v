`timescale 1ns/1ns

// Helper module for Gaussian Blur (Stencil Stage)
module gaussian_blur_3x3 #(
    parameter IMG_WIDTH = 256,
    parameter PIXEL_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] blur_pixel,
    output reg valid_out
);
    reg [PIXEL_W-1:0] line_buffer[0:2][0:IMG_WIDTH-1]; // Line buffer for 3 rows
    reg [8:0] sum;  // Use a larger bit-width to avoid overflow in sum
    reg [1:0] row_select; // Row selector for line buffer
    integer i, j, k;

    // Corrected initialization of Gaussian kernel coefficients as separate localparams
    localparam [3:0] KERNEL_0_0 = 4'd1, KERNEL_0_1 = 4'd2, KERNEL_0_2 = 4'd1;
    localparam [3:0] KERNEL_1_0 = 4'd2, KERNEL_1_1 = 4'd4, KERNEL_1_2 = 4'd2;
    localparam [3:0] KERNEL_2_0 = 4'd1, KERNEL_2_1 = 4'd2, KERNEL_2_2 = 4'd1;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buffer[0][i] <= 0;
                line_buffer[1][i] <= 0;
                line_buffer[2][i] <= 0;
            end
            blur_pixel <= 0;
            valid_out <= 0;
            row_select <= 0;
        end else if (valid_in) begin
            // Shift pixels into line buffer
            line_buffer[0][row_select] <= pixel_in;
            line_buffer[1][row_select] <= line_buffer[0][row_select];
            line_buffer[2][row_select] <= line_buffer[1][row_select];

            if (row_select == IMG_WIDTH-1) begin
                row_select <= 0;
                valid_out <= 1;
            end else begin
                row_select <= row_select + 1;
                valid_out <= 0;
            end

            // Compute Gaussian blur
            sum = 0;
            sum = sum + line_buffer[0][row_select] * KERNEL_0_0;
            sum = sum + line_buffer[0][row_select + 1] * KERNEL_0_1;
            sum = sum + line_buffer[0][row_select + 2] * KERNEL_0_2;
            sum = sum + line_buffer[1][row_select] * KERNEL_1_0;
            sum = sum + line_buffer[1][row_select + 1] * KERNEL_1_1;
            sum = sum + line_buffer[1][row_select + 2] * KERNEL_1_2;
            sum = sum + line_buffer[2][row_select] * KERNEL_2_0;
            sum = sum + line_buffer[2][row_select + 1] * KERNEL_2_1;
            sum = sum + line_buffer[2][row_select + 2] * KERNEL_2_2;

            blur_pixel <= sum >> 4; // Divide by 16 to normalize
        end
    end
endmodule

// Main module implementing the Unsharp Mask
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
    // Intermediate signals
    wire [PIXEL_W-1:0] blur_pixel;
    wire valid_blur;
    reg [PIXEL_W:0] high_freq;  // Extended bit-width for intermediate calculations
    reg [PIXEL_W:0] scaled_high_freq; // Extended bit-width for scaling
    reg [PIXEL_W:0] sharpened_pixel; // Extended bit-width for final addition

    // Instantiate Gaussian Blur stage
    gaussian_blur_3x3 #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W)
    ) blur_stage (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .blur_pixel(blur_pixel),
        .valid_out(valid_blur)
    );

    // Step 3: Pointwise Subtraction (High-Frequency Component)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            high_freq <= 0;
        end else if (valid_blur) begin
            high_freq <= pixel_in - blur_pixel;
        end
    end

    // Step 4: Pointwise Scaling (Gain Application)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            scaled_high_freq <= 0;
        end else if (valid_blur) begin
            scaled_high_freq <= high_freq * gain[GAIN_W-1:0];
        end
    end

    // Step 5: Reconstruction (Sharpened Output)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sharpened_pixel <= 0;
            valid_out <= 0;
        end else if (valid_blur) begin
            sharpened_pixel <= pixel_in + scaled_high_freq;
            // Clamping to 8-bit range
            pixel_out <= (sharpened_pixel > 255) ? 255 : (sharpened_pixel < 0) ? 0 : sharpened_pixel[PIXEL_W-1:0];
            valid_out <= valid_blur;
        end
    end
endmodule