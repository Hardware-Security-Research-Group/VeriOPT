`timescale 1ns/1ns

// Stage 1: Sobel Operator Implementation for Image Gradients
module sobel_operator #(
    parameter IMG_WIDTH = 128,
    parameter PIXEL_W = 8,
    parameter GRAD_W = 16
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [GRAD_W-1:0] I_x,
    output reg [GRAD_W-1:0] I_y,
    output reg valid_out
);
    // Line buffers and shift registers to handle the 3x3 stencil for Sobel operation
    reg [PIXEL_W-1:0] line_buffer1 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_buffer2 [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] window [0:2][0:2];

    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_buffer1[i] <= 0;
                line_buffer2[i] <= 0;
            end
            valid_out <= 0;
        end else if (valid_in) begin
            // Shift the window and update line buffers
            for (i = 0; i < IMG_WIDTH-1; i = i + 1) begin
                line_buffer1[i] <= line_buffer1[i+1];
                line_buffer2[i] <= line_buffer2[i+1];
            end
            line_buffer1[IMG_WIDTH-1] <= pixel_in;
            line_buffer2[IMG_WIDTH-1] <= line_buffer1[IMG_WIDTH-1];

            // Update window
            window[0][0] <= window[0][1];
            window[0][1] <= window[0][2];
            window[0][2] <= line_buffer2[0];
            window[1][0] <= window[1][1];
            window[1][1] <= window[1][2];
            window[1][2] <= line_buffer1[0];
            window[2][0] <= window[2][1];
            window[2][1] <= window[2][2];
            window[2][2] <= pixel_in;
            
            // Calculate I_x and I_y using Sobel operator
            I_x <= (window[0][2] + 2*window[1][2] + window[2][2]) - (window[0][0] + 2*window[1][0] + window[2][0]);
            I_y <= (window[2][0] + 2*window[2][1] + window[2][2]) - (window[0][0] + 2*window[0][1] + window[0][2]);
            
            valid_out <= 1;
        end
    end
endmodule

// Stage 2: Gaussian Smoothing and Gradient Products
module gaussian_smoothing #(
    parameter GRAD_W = 16
)(
    input clk,
    input rst,
    input [GRAD_W-1:0] I_x,
    input [GRAD_W-1:0] I_y,
    input valid_in,
    output reg [GRAD_W-1:0] I_x2,
    output reg [GRAD_W-1:0] I_y2,
    output reg [GRAD_W-1:0] I_xy,
    output reg valid_out
);
    // Fixed: Simplified `localparam` declaration for Gaussian kernel
    localparam [8:0] GAUSS_KERNEL = 9'b0001_0010_0001_0010_0100_0010_0001_0010_0001; // Flattened representation

    // Buffers to perform Gaussian smoothing
    reg [GRAD_W-1:0] gauss_line1 [0:2];
    reg [GRAD_W-1:0] gauss_line2 [0:2];
    reg [GRAD_W-1:0] gauss_line3 [0:2];

    integer x, y;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            // Compute gradient products
            gauss_line1[0] <= I_x * I_x;
            gauss_line2[0] <= I_y * I_y;
            gauss_line3[0] <= I_x * I_y;

            // Apply Gaussian smoothing
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;

            for (x = 0; x < 3; x = x + 1) begin
                for (y = 0; y < 3; y = y + 1) begin
                    I_x2 <= I_x2 + (GAUSS_KERNEL[x*3+y] * gauss_line1[y]);
                    I_y2 <= I_y2 + (GAUSS_KERNEL[x*3+y] * gauss_line2[y]);
                    I_xy <= I_xy + (GAUSS_KERNEL[x*3+y] * gauss_line3[y]);
                end
            end

            valid_out <= 1;
        end
    end
endmodule

// Stage 3: Harris Response Calculation
module harris_response #(
    parameter GRAD_W = 16,
    parameter RESP_W = 32,
    parameter K_W = 8
)(
    input clk,
    input rst,
    input [GRAD_W-1:0] I_x2,
    input [GRAD_W-1:0] I_y2,
    input [GRAD_W-1:0] I_xy,
    input [K_W-1:0] k_param,
    input valid_in,
    output reg [RESP_W-1:0] R,
    output reg valid_out
);
    // Calculate determinant and trace
    wire [RESP_W-1:0] det = I_x2 * I_y2 - I_xy * I_xy;
    wire [RESP_W-1:0] trace = I_x2 + I_y2;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            R <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            R <= det - (k_param * (trace * trace));
            valid_out <= 1;
        end
    end
endmodule

// Stage 4: Corner Detection (Thresholding)
module corner_detection #(
    parameter RESP_W = 32
)(
    input clk,
    input rst,
    input [RESP_W-1:0] R,
    input [RESP_W-1:0] threshold,
    input valid_in,
    output reg is_corner,
    output reg valid_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            if (R > threshold)
                is_corner <= 1;
            else
                is_corner <= 0;
            
            valid_out <= 1;
        end
    end
endmodule

// Top-level Module: Harris Corner Detector
module harris_corner #(
    parameter IMG_WIDTH = 128,
    parameter IMG_HEIGHT = 128,
    parameter PIXEL_W = 8,
    parameter GRAD_W = 16,
    parameter RESP_W = 32,
    parameter K_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    input [RESP_W-1:0] threshold,
    input [K_W-1:0] k_param,
    output is_corner,
    output valid_out
);
    wire [GRAD_W-1:0] I_x, I_y;
    wire valid_grad;
    
    wire [GRAD_W-1:0] I_x2, I_y2, I_xy;
    wire valid_smooth;
    
    wire [RESP_W-1:0] R;
    wire valid_harris;
    
    // Instantiate stages
    sobel_operator #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W),
        .GRAD_W(GRAD_W)
    ) sobel_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .I_x(I_x),
        .I_y(I_y),
        .valid_out(valid_grad)
    );
    
    gaussian_smoothing #(
        .GRAD_W(GRAD_W)
    ) gaussian_inst (
        .clk(clk),
        .rst(rst),
        .I_x(I_x),
        .I_y(I_y),
        .valid_in(valid_grad),
        .I_x2(I_x2),
        .I_y2(I_y2),
        .I_xy(I_xy),
        .valid_out(valid_smooth)
    );
    
    harris_response #(
        .GRAD_W(GRAD_W),
        .RESP_W(RESP_W),
        .K_W(K_W)
    ) harris_inst (
        .clk(clk),
        .rst(rst),
        .I_x2(I_x2),
        .I_y2(I_y2),
        .I_xy(I_xy),
        .k_param(k_param),
        .valid_in(valid_smooth),
        .R(R),
        .valid_out(valid_harris)
    );
    
    corner_detection #(
        .RESP_W(RESP_W)
    ) corner_inst (
        .clk(clk),
        .rst(rst),
        .R(R),
        .threshold(threshold),
        .valid_in(valid_harris),
        .is_corner(is_corner),
        .valid_out(valid_out)
    );
endmodule