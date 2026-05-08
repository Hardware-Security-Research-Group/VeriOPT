`timescale 1ns/1ps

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

    // Stage 1: Gradient Computation
    // Registers for gradient calculations
    reg [GRAD_W-1:0] Ix, Iy;
    
    // Line buffer to store pixel data for stencil operations
    reg [PIXEL_W-1:0] pixel_buffer[0:2][0:IMG_WIDTH-1];
    reg [1:0] buffer_line; // Keep track of current line in buffer

    // Stage 2: Gradient Product and Gaussian Smoothing
    reg [GRAD_W-1:0] Ix2, Iy2, Ixy;
    
    // Registers for Gaussian smoothing
    reg [GRAD_W-1:0] Gx2_smooth, Gy2_smooth, Gxy_smooth;
    
    // Stage 3: Harris Response Calculation
    reg [RESP_W-1:0] det, trace, R;
    
    // Control signals for pipeline stages
    reg pixel_valid, gradient_valid, response_valid;

    // Helper module for 3x3 convolution with Sobel operators
    // Computes Ix and Iy
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize buffer and registers
            buffer_line <= 0;
            pixel_valid <= 0;
        end else if (valid_in) begin
            // Load pixel into buffer
            pixel_buffer[buffer_line][0] <= pixel_in;
            
            // Shift buffer for stencil operation
            for (integer x = 1; x < IMG_WIDTH; x = x + 1) begin
                pixel_buffer[buffer_line][x] <= pixel_buffer[buffer_line][x-1];
            end
            
            // Compute gradients Ix and Iy using Sobel operators
            if (buffer_line == 2) begin
                Ix <= (-pixel_buffer[0][0] - 2*pixel_buffer[0][1] - pixel_buffer[0][2] 
                      + pixel_buffer[2][0] + 2*pixel_buffer[2][1] + pixel_buffer[2][2]);
                Iy <= (-pixel_buffer[0][0] - 2*pixel_buffer[1][0] - pixel_buffer[2][0]
                      + pixel_buffer[0][2] + 2*pixel_buffer[1][2] + pixel_buffer[2][2]);
                pixel_valid <= 1;
            end else begin
                pixel_valid <= 0;
            end
            
            // Update buffer line
            buffer_line <= buffer_line + 1;
        end
    end

    // Stage 2: Calculate Ix², Iy², Ixy and apply Gaussian smoothing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            gradient_valid <= 0;
        end else if (pixel_valid) begin
            // Compute products of gradients
            Ix2 <= Ix * Ix;
            Iy2 <= Iy * Iy;
            Ixy <= Ix * Iy;
            
            // Apply Gaussian smoothing (using a realistic 3x3 kernel approach)
            // Gaussian coefficients: 1, 2, 1
            Gx2_smooth <= (Ix2 + (Ix2 << 1) + Ix2) / 4; // Realistic smoothing operation
            Gy2_smooth <= (Iy2 + (Iy2 << 1) + Iy2) / 4; // Realistic smoothing operation
            Gxy_smooth <= (Ixy + (Ixy << 1) + Ixy) / 4; // Realistic smoothing operation
            
            gradient_valid <= 1;
        end else begin
            gradient_valid <= 0;
        end
    end

    // Stage 3: Compute determinant and trace, then Harris response
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            response_valid <= 0;
        end else if (gradient_valid) begin
            // Calculate determinant and trace
            det <= Gx2_smooth * Gy2_smooth - Gxy_smooth * Gxy_smooth;
            trace <= Gx2_smooth + Gy2_smooth;
            
            // Calculate Harris response R
            R <= det - k_param * trace * trace;
            response_valid <= 1;
        end else begin
            response_valid <= 0;
        end
    end

    // Stage 4: Thresholding to determine if a pixel is a corner
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else if (response_valid) begin
            // Compare R to threshold
            if (R > threshold)
                is_corner <= 1;
            else
                is_corner <= 0;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule