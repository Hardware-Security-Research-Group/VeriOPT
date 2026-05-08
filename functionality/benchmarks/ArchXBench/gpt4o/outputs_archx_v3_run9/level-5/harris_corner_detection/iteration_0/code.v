`timescale 1ns/1ps

// Helper Module: Line Buffer for storing image rows (Stage 1)
module line_buffer #(parameter IMG_WIDTH = 128, parameter PIXEL_W = 8) (
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output [PIXEL_W-1:0] line_out
);
    reg [PIXEL_W-1:0] buffer [0:IMG_WIDTH-1];
    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift the buffer and insert the new pixel
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= pixel_in;
        end
    end
    
    assign line_out = buffer[IMG_WIDTH-1];
endmodule

// Main Module: Harris Corner Detector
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

    // Internal signals for gradients and products
    reg [GRAD_W-1:0] I_x, I_y;
    reg [GRAD_W-1:0] I_x2, I_y2, I_xy;
    reg [RESP_W-1:0] R;
    reg [GRAD_W-1:0] det, trace;

    // Stencil Buffers
    wire [PIXEL_W-1:0] line1, line2, line3;
    line_buffer #(.IMG_WIDTH(IMG_WIDTH), .PIXEL_W(PIXEL_W)) line_buf1(clk, rst, pixel_in, valid_in, line1);
    line_buffer #(.IMG_WIDTH(IMG_WIDTH), .PIXEL_W(PIXEL_W)) line_buf2(clk, rst, line1, valid_in, line2);
    line_buffer #(.IMG_WIDTH(IMG_WIDTH), .PIXEL_W(PIXEL_W)) line_buf3(clk, rst, line2, valid_in, line3);

    // Stage 1: Gradient Computation (Sobel Operators)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x <= 0;
            I_y <= 0;
        end else if (valid_in) begin
            // Compute I_x using Sobel Gx kernel
            I_x <= (line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]) + ((line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]) << 1) + (line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]);
            // Compute I_y using Sobel Gy kernel
            I_y <= (line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]) + ((line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]) << 1) + (line1[PIXEL_W-1:0] - line3[PIXEL_W-1:0]);
        end
    end

    // Stage 2: Compute Products and Gaussian Smoothing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
        end else if (valid_in) begin
            // Compute the products
            I_x2 <= I_x * I_x;
            I_y2 <= I_y * I_y;
            I_xy <= I_x * I_y;
            // Apply Gaussian smoothing
            I_x2 <= (I_x2 + I_x2 + I_x2) >> 1; // Simple approximation for smoothing
            I_y2 <= (I_y2 + I_y2 + I_y2) >> 1; // Simple approximation for smoothing
            I_xy <= (I_xy + I_xy + I_xy) >> 1; // Simple approximation for smoothing
        end
    end

    // Stage 3: Harris Response Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            R <= 0;
        end else if (valid_in) begin
            // Calculate determinant and trace
            det <= I_x2 * I_y2 - I_xy * I_xy;
            trace <= I_x2 + I_y2;
            // Calculate Harris response
            R <= det - k_param * (trace * trace);
        end
    end

    // Stage 4: Thresholding
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Compare R with threshold
            if (R > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule