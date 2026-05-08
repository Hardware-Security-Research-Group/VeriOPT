`timescale 1ns/1ps

// Helper module for Gaussian Smoothing (3x3)
module gaussian_smooth #(
    parameter GRAD_W = 16
) (
    input [GRAD_W-1:0] p00, p01, p02,
    input [GRAD_W-1:0] p10, p11, p12,
    input [GRAD_W-1:0] p20, p21, p22,
    output reg [GRAD_W-1:0] smoothed
);
    always @* begin
        // Simple averaging for Gaussian smoothing (weights can be adjusted for different kernels)
        smoothed = (p00 + p01 + p02 + p10 + p11 + p12 + p20 + p21 + p22) / 9;
    end
endmodule

// Module for Harris Corner Detection
module harris_corner #(
    parameter IMG_WIDTH = 128,
    parameter IMG_HEIGHT = 128,
    parameter PIXEL_W = 8,
    parameter GRAD_W = 16,
    parameter RESP_W = 32,
    parameter K_W = 8
) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [RESP_W-1:0] threshold,
    input [K_W-1:0] k_param,
    output reg is_corner,
    output reg valid_out
);

    // Stage 1: Gradient Calculation
    reg [PIXEL_W-1:0] line_buffer[0:2][0:IMG_WIDTH-1]; // 3-line buffer for 3x3 stencil
    reg [GRAD_W-1:0] I_x, I_y;

    // Stage 2: Gradient Products and Gaussian Smoothing
    reg [2*GRAD_W-1:0] I_x2, I_y2, I_xy;
    wire [GRAD_W-1:0] I_x2_sm, I_y2_sm, I_xy_sm;

    // Stage 3: Harris Response Calculation
    reg [RESP_W-1:0] determinant, trace, R;

    // Instantiate Gaussian Smoothing Modules
    gaussian_smooth #(.GRAD_W(2*GRAD_W)) gs_x2 (
        .p00(I_x2), .p01(I_x2), .p02(I_x2),
        .p10(I_x2), .p11(I_x2), .p12(I_x2),
        .p20(I_x2), .p21(I_x2), .p22(I_x2),
        .smoothed(I_x2_sm)
    );

    gaussian_smooth #(.GRAD_W(2*GRAD_W)) gs_y2 (
        .p00(I_y2), .p01(I_y2), .p02(I_y2),
        .p10(I_y2), .p11(I_y2), .p12(I_y2),
        .p20(I_y2), .p21(I_y2), .p22(I_y2),
        .smoothed(I_y2_sm)
    );

    gaussian_smooth #(.GRAD_W(2*GRAD_W)) gs_xy (
        .p00(I_xy), .p01(I_xy), .p02(I_xy),
        .p10(I_xy), .p11(I_xy), .p12(I_xy),
        .p20(I_xy), .p21(I_xy), .p22(I_xy),
        .smoothed(I_xy_sm)
    );

    // Line buffer management
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize line buffers
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buffer[0][i] <= 0;
                line_buffer[1][i] <= 0;
                line_buffer[2][i] <= 0;
            end
        end else if (valid_in) begin
            // Shift line buffers
            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                line_buffer[0][i+1] <= line_buffer[0][i];
                line_buffer[1][i+1] <= line_buffer[1][i];
                line_buffer[2][i+1] <= line_buffer[2][i];
            end
            line_buffer[0][0] <= line_buffer[1][IMG_WIDTH-1];
            line_buffer[1][0] <= line_buffer[2][IMG_WIDTH-1];
            line_buffer[2][0] <= pixel_in;
        end
    end

    // Compute gradients using Sobel operators
    always @(posedge clk) begin
        if (valid_in) begin
            // Sobel X and Y
            I_x <= line_buffer[0][0] - line_buffer[0][2] + 
                   (line_buffer[1][0] << 1) - (line_buffer[1][2] << 1) + 
                   line_buffer[2][0] - line_buffer[2][2];

            I_y <= line_buffer[0][0] + (line_buffer[0][1] << 1) + line_buffer[0][2] -
                   line_buffer[2][0] - (line_buffer[2][1] << 1) - line_buffer[2][2];
        end
    end

    // Compute gradient products and apply Gaussian smoothing
    always @(posedge clk) begin
        if (valid_in) begin
            I_x2 <= I_x * I_x;
            I_y2 <= I_y * I_y;
            I_xy <= I_x * I_y;
        end
    end

    // Compute Harris response
    always @(posedge clk) begin
        if (valid_in) begin
            determinant <= I_x2_sm * I_y2_sm - I_xy_sm * I_xy_sm;
            trace <= I_x2_sm + I_y2_sm;
            R <= determinant - (k_param * trace * trace);
        end
    end

    // Thresholding to determine corners
    always @(posedge clk) begin
        if (valid_in) begin
            is_corner <= (R > threshold) ? 1 : 0;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule