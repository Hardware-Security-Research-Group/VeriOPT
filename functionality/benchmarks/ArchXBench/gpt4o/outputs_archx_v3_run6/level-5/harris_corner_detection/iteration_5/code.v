`timescale 1ns/1ns

module harris_corner #(
    parameter IMG_WIDTH = 256,
    parameter IMG_HEIGHT = 256,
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

    localparam SOBEL_W = 3;  // 3x3 Sobel operator

    // Gradient registers
    reg [GRAD_W-1:0] I_x, I_y;
    reg [RESP_W-1:0] I_x2, I_y2, I_xy;
    reg [RESP_W-1:0] det, trace, R;

    // Line buffers
    reg [PIXEL_W-1:0] line_top [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_mid [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_bot [0:IMG_WIDTH-1];
    integer i;

    // Counter to manage pipeline fill
    reg [3:0] stage_counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all outputs and registers
            is_corner <= 0;
            valid_out <= 0;
            I_x <= 0;
            I_y <= 0;
            I_x2 <= 0;
            I_y2 <= 0;
            I_xy <= 0;
            stage_counter <= 0;
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_top[i] <= 0;
                line_mid[i] <= 0;
                line_bot[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift line buffers and insert new pixel
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                line_top[i] <= line_top[i-1];
                line_mid[i] <= line_mid[i-1];
                line_bot[i] <= line_bot[i-1];
            end
            line_top[0] <= pixel_in;
            line_mid[0] <= line_top[0];
            line_bot[0] <= line_mid[0];
            if (stage_counter < 3) begin
                stage_counter <= stage_counter + 1;
            end
        end
    end

    always @(*) begin
        if (!rst && valid_in) begin
            // Sobel Gx
            I_x = (line_top[2] - line_top[0]) + 2 * (line_mid[2] - line_mid[0]) + (line_bot[2] - line_bot[0]);
            // Sobel Gy
            I_y = (line_bot[0] - line_top[0]) + 2 * (line_bot[1] - line_top[1]) + (line_bot[2] - line_top[2]);
        end
    end

    always @(posedge clk) begin
        if (!rst) begin
            // Squared gradients
            I_x2 <= I_x * I_x;
            I_y2 <= I_y * I_y;
            I_xy <= I_x * I_y;
        end
    end

    always @(posedge clk) begin
        if (!rst) begin
            // Calculate determinant and trace
            det <= I_x2 * I_y2 - I_xy * I_xy;
            trace <= I_x2 + I_y2;
            // Compute Harris response R
            R <= det - k_param * trace * trace;
        end
    end

    always @(posedge clk) begin
        if (!rst) begin
            // Ensure valid_out is only asserted when the pipeline is full
            valid_out <= (stage_counter >= 3) && valid_in;

            // Compare R with threshold for corner detection
            if (R > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
        end
    end

endmodule