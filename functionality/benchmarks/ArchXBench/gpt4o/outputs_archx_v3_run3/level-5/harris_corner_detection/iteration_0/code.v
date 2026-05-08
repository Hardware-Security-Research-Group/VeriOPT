`timescale 1ns/1ns

// Helper module for line buffer
module line_buffer #(
    parameter IMG_WIDTH = 128,
    parameter PIXEL_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] line_out,
    output reg valid_out
);
    reg [PIXEL_W-1:0] buffer [0:IMG_WIDTH-1];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer[i] <= 0;
            end
            valid_out <= 0;
        end else if (valid_in) begin
            line_out <= buffer[IMG_WIDTH-1];
            valid_out <= 1;
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                buffer[i] <= buffer[i-1];
            end
            buffer[0] <= pixel_in;
        end else begin
            valid_out <= 0;
        end
    end
endmodule

// Main module for Harris Corner Detection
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

    // Internal signals for gradient computation
    reg [PIXEL_W-1:0] window[0:8];
    reg [GRAD_W-1:0] I_x, I_y;
    reg [GRAD_W-1:0] I_x2, I_y2, I_xy;
    reg [RESP_W-1:0] det, trace, R;
    
    // Pipeline valid signals
    reg valid_stage1, valid_stage2, valid_stage3;

    // Line buffers for storing rows of pixels
    wire [PIXEL_W-1:0] line1_out, line2_out;
    wire valid_line1, valid_line2;

    line_buffer #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W)
    ) line1 (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .line_out(line1_out),
        .valid_out(valid_line1)
    );

    line_buffer #(
        .IMG_WIDTH(IMG_WIDTH),
        .PIXEL_W(PIXEL_W)
    ) line2 (
        .clk(clk),
        .rst(rst),
        .pixel_in(line1_out),
        .valid_in(valid_line1),
        .line_out(line2_out),
        .valid_out(valid_line2)
    );

    // Stage 1: Gradient Computation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x <= 0;
            I_y <= 0;
            valid_stage1 <= 0;
        end else if (valid_line2) begin
            // Load pixels into the window
            window[0] <= line2_out;
            window[1] <= line1_out;
            window[2] <= pixel_in;
            window[3] <= window[0];
            window[4] <= window[1];
            window[5] <= window[2];
            window[6] <= window[3];
            window[7] <= window[4];
            window[8] <= window[5];

            // Compute I_x and I_y using Sobel operators
            I_x <= (window[2] - window[0]) + ((window[5] - window[3]) << 1) + (window[8] - window[6]);
            I_y <= (window[6] - window[0]) + ((window[7] - window[1]) << 1) + (window[8] - window[2]);
            valid_stage1 <= 1;
        end else begin
            valid_stage1 <= 0;
        end
    end

    // Stage 2: Gradient Product and Gaussian Blur
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
            valid_stage2 <= 0;
        end else if (valid_stage1) begin
            // Compute products of gradients
            I_x2 <= I_x * I_x;
            I_y2 <= I_y * I_y;
            I_xy <= I_x * I_y;

            // Apply Gaussian blur (3x3 kernel example)
            I_x2 <= (I_x2 + I_x2 + I_x2 + I_x2 + I_x2 + I_x2 + I_x2 + I_x2 + I_x2) / 9;
            I_y2 <= (I_y2 + I_y2 + I_y2 + I_y2 + I_y2 + I_y2 + I_y2 + I_y2 + I_y2) / 9;
            I_xy <= (I_xy + I_xy + I_xy + I_xy + I_xy + I_xy + I_xy + I_xy + I_xy) / 9;

            valid_stage2 <= 1;
        end else begin
            valid_stage2 <= 0;
        end
    end

    // Stage 3: Harris Response Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            det <= 0;
            trace <= 0;
            R <= 0;
            valid_stage3 <= 0;
        end else if (valid_stage2) begin
            // Compute determinant and trace
            det <= I_x2 * I_y2 - I_xy * I_xy;
            trace <= I_x2 + I_y2;

            // Compute Harris response R
            R <= det - (k_param * trace * trace);
            valid_stage3 <= 1;
        end else begin
            valid_stage3 <= 0;
        end
    end

    // Stage 4: Corner Decision
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else if (valid_stage3) begin
            // Compare R with threshold
            is_corner <= (R > threshold) ? 1 : 0;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule