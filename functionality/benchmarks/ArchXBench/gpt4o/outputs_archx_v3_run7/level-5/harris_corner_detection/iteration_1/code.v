`timescale 1ns / 1ps

// Module Definitions for Helper Modules
module LineBuffer #(parameter WIDTH = 8, DEPTH = 128) (
    input clk,
    input rst,
    input en,
    input [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] row1,
    output reg [WIDTH-1:0] row2,
    output reg [WIDTH-1:0] row3
);
    reg [WIDTH-1:0] buffer [0:DEPTH-1];
    integer i;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                buffer[i] <= 0;
            end
        end else if (en) begin
            row1 <= buffer[DEPTH-1];
            for (i = 0; i < DEPTH-1; i = i + 1) begin
                buffer[i+1] <= buffer[i];
            end
            buffer[0] <= data_in;
            row2 <= row1;
            row3 <= row2;
        end
    end
endmodule

// Gaussian Smoothing Module
module GaussianSmoothing #(parameter WIDTH = 16) (
    input [WIDTH-1:0] data_in[0:8],
    output reg [WIDTH-1:0] data_out
);
    always @(*) begin
        data_out = (data_in[0] + 2*data_in[1] + data_in[2] +
                    2*data_in[3] + 4*data_in[4] + 2*data_in[5] +
                    data_in[6] + 2*data_in[7] + data_in[8]) >> 4; // Normalize sum
    end
endmodule

// Main Harris Corner Detector Module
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

    // Internal signals for line buffers
    wire [PIXEL_W-1:0] row1, row2, row3;

    // Instantiate line buffer
    LineBuffer #(.WIDTH(PIXEL_W), .DEPTH(IMG_WIDTH)) line_buffer (
        .clk(clk),
        .rst(rst),
        .en(valid_in),
        .data_in(pixel_in),
        .row1(row1),
        .row2(row2),
        .row3(row3)
    );

    // Gradient calculation
    reg signed [GRAD_W-1:0] I_x, I_y;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x <= 0;
            I_y <= 0;
        end else if (valid_in) begin
            // Sobel operator for gradient calculation
            I_x <= (row1[2] + 2*row2[2] + row3[2]) - (row1[0] + 2*row2[0] + row3[0]);
            I_y <= (row3[0] + 2*row3[1] + row3[2]) - (row1[0] + 2*row1[1] + row1[2]);
        end
    end

    // Gaussian smoothing and product calculation
    reg [GRAD_W*2-1:0] I_x2, I_y2, I_xy;
    reg [GRAD_W*2-1:0] smooth_Ix2, smooth_Iy2, smooth_Ixy;

    // Define matrices for Gaussian smoothing
    reg [GRAD_W*2-1:0] I_x2_matrix [0:8]; // Matrix for I_x²
    reg [GRAD_W*2-1:0] I_y2_matrix [0:8]; // Matrix for I_y²
    reg [GRAD_W*2-1:0] I_xy_matrix [0:8]; // Matrix for I_x·I_y

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
        end else if (valid_in) begin
            I_x2 <= I_x * I_x; // I_x²
            I_y2 <= I_y * I_y; // I_y²
            I_xy <= I_x * I_y; // I_x·I_y
        end
    end

    // Populate matrices for smoothing
    always @(posedge clk) begin
        if (valid_in) begin
            // Fill the smoothing matrices with the same gradient product values
            I_x2_matrix[0] <= I_x2;
            I_x2_matrix[1] <= I_x2;
            I_x2_matrix[2] <= I_x2;
            I_x2_matrix[3] <= I_x2;
            I_x2_matrix[4] <= I_x2;
            I_x2_matrix[5] <= I_x2;
            I_x2_matrix[6] <= I_x2;
            I_x2_matrix[7] <= I_x2;
            I_x2_matrix[8] <= I_x2;

            I_y2_matrix[0] <= I_y2;
            I_y2_matrix[1] <= I_y2;
            I_y2_matrix[2] <= I_y2;
            I_y2_matrix[3] <= I_y2;
            I_y2_matrix[4] <= I_y2;
            I_y2_matrix[5] <= I_y2;
            I_y2_matrix[6] <= I_y2;
            I_y2_matrix[7] <= I_y2;
            I_y2_matrix[8] <= I_y2;

            I_xy_matrix[0] <= I_xy;
            I_xy_matrix[1] <= I_xy;
            I_xy_matrix[2] <= I_xy;
            I_xy_matrix[3] <= I_xy;
            I_xy_matrix[4] <= I_xy;
            I_xy_matrix[5] <= I_xy;
            I_xy_matrix[6] <= I_xy;
            I_xy_matrix[7] <= I_xy;
            I_xy_matrix[8] <= I_xy;
        end
    end

    // Gaussian smoothing
    GaussianSmoothing #(.WIDTH(GRAD_W*2)) smooth_Ix2_inst (
        .data_in(I_x2_matrix),
        .data_out(smooth_Ix2)
    );

    GaussianSmoothing #(.WIDTH(GRAD_W*2)) smooth_Iy2_inst (
        .data_in(I_y2_matrix),
        .data_out(smooth_Iy2)
    );

    GaussianSmoothing #(.WIDTH(GRAD_W*2)) smooth_Ixy_inst (
        .data_in(I_xy_matrix),
        .data_out(smooth_Ixy)
    );

    // Harris response calculation
    reg [RESP_W-1:0] det, trace, R;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            det <= 0;
            trace <= 0;
            R <= 0;
        end else if (valid_in) begin
            det <= smooth_Ix2 * smooth_Iy2 - (smooth_Ixy * smooth_Ixy);
            trace <= smooth_Ix2 + smooth_Iy2;
            R <= det - (k_param * trace * trace);
        end
    end

    // Thresholding and corner detection
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else if (valid_in) begin
            is_corner <= (R > threshold) ? 1 : 0;
            valid_out <= valid_in;
        end
    end

endmodule