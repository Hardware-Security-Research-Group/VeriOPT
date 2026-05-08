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

    // Internal registers and wires
    reg [PIXEL_W-1:0] line_buffer [0:2][0:IMG_WIDTH-1]; // Line buffers for windowing
    reg [PIXEL_W-1:0] window [0:2][0:2]; // 3x3 window
    reg [GRAD_W-1:0] ix, iy; // Gradient values
    reg [GRAD_W-1:0] ix2, iy2, ixy; // Gradient products
    reg [RESP_W-1:0] det, trace, R; // Harris response components
    reg [GRAD_W-1:0] g_ix2, g_iy2, g_ixy; // Smoothed gradient products

    // Declare loop variables outside the procedural block
    integer i, j, col, r, c;

    // Stage 1: Gradient Computation using Sobel Operators
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset line buffers
            for (i = 0; i < 3; i = i + 1) begin
                for (j = 0; j < IMG_WIDTH; j = j + 1) begin
                    line_buffer[i][j] <= 0;
                end
            end
        end else if (valid_in) begin
            // Shift line buffers and load new pixel
            for (col = 0; col < IMG_WIDTH; col = col + 1) begin
                if (col == 0) begin
                    line_buffer[0][col] <= pixel_in;
                end else begin
                    line_buffer[0][col] <= line_buffer[0][col - 1];
                end
            end

            // Update 3x3 window from line buffers
            for (r = 0; r < 3; r = r + 1) begin
                for (c = 0; c < 3; c = c + 1) begin
                    if (c < 2) begin
                        window[r][c] <= window[r][c+1];
                    end else begin
                        window[r][c] <= line_buffer[r][col];
                    end
                end
            end

            // Compute I_x and I_y using Sobel operators
            ix <= (window[0][2] - window[0][0]) + 2*(window[1][2] - window[1][0]) + (window[2][2] - window[2][0]);
            iy <= (window[2][0] - window[0][0]) + 2*(window[2][1] - window[0][1]) + (window[2][2] - window[0][2]);
        end
    end

    // Stage 2: Gradient Products and Gaussian Smoothing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ix2 <= 0;
            iy2 <= 0;
            ixy <= 0;
            g_ix2 <= 0;
            g_iy2 <= 0;
            g_ixy <= 0;
        end else begin
            // Compute gradient products
            ix2 <= ix * ix; // I_x^2
            iy2 <= iy * iy; // I_y^2
            ixy <= ix * iy; // I_x * I_y

            // Apply Gaussian smoothing (simplified version)
            // Gaussian coefficients: 1, 2, 1
            g_ix2 <= (ix2 + 2*ix2 + ix2) / 4;
            g_iy2 <= (iy2 + 2*iy2 + iy2) / 4;
            g_ixy <= (ixy + 2*ixy + ixy) / 4;
        end
    end

    // Stage 3: Harris Response Calculation
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            det <= 0;
            trace <= 0;
            R <= 0;
        end else begin
            det <= g_ix2 * g_iy2 - g_ixy * g_ixy; // Determinant
            trace <= g_ix2 + g_iy2; // Trace
            R <= det - (k_param * trace * trace); // R = det - k * trace^2
        end
    end

    // Stage 4: Thresholding and Output Decision
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0;
        end else begin
            if (R > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
            valid_out <= valid_in; // Propagate valid signal
        end
    end

endmodule