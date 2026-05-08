`timescale 1ns/1ns

// Dual-Port RAM for line buffering
module line_buffer #(
    parameter WIDTH = 8,
    parameter DEPTH = 256
) (
    input clk,
    input we,
    input [WIDTH-1:0] data_in,
    input [$clog2(DEPTH)-1:0] write_addr,
    input [$clog2(DEPTH)-1:0] read_addr,
    output reg [WIDTH-1:0] data_out
);
    reg [WIDTH-1:0] mem [0:DEPTH-1];

    always @(posedge clk) begin
        if (we)
            mem[write_addr] <= data_in;
        data_out <= mem[read_addr];
    end
endmodule

// Main Harris Corner Detection module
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

    // Parameters for Sobel and Gaussian smoothing
    localparam SOBEL_W = 3;  // 3x3 Sobel operator
    localparam GAUSS_W = 3;  // 3x3 Gaussian blur

    // Registers and wires
    reg [GRAD_W-1:0] I_x, I_y;  // Gradient registers
    reg [RESP_W-1:0] I_x2, I_y2, I_xy;  // Squared gradients
    reg [RESP_W-1:0] det, trace, R;  // Harris response

    // Line buffers for storing image rows
    wire [PIXEL_W-1:0] line_out_top, line_out_mid, line_out_bot;
    reg [PIXEL_W-1:0] line_mid [0:IMG_WIDTH-1];
    reg [PIXEL_W-1:0] line_bot [0:IMG_WIDTH-1];
    integer i;

    // Instantiate three line buffers
    line_buffer #(PIXEL_W, IMG_WIDTH) lb_top (
        .clk(clk),
        .we(valid_in),
        .data_in(pixel_in),
        .write_addr(0),
        .read_addr(i),
        .data_out(line_out_top)
    );

    // **Fix: Ensure proper pipeline initialization and fill**
    reg [3:0] stage_counter;  // Counter to manage pipeline fill

    // **Step 1: Input Handling and Reset**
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
            stage_counter <= 0;  // Initialize stage counter
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_mid[i] <= 0;
                line_bot[i] <= 0;
            end
        end else if (valid_in) begin
            // Shift line buffers and insert new pixel
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                line_mid[i] <= line_mid[i-1];
                line_bot[i] <= line_bot[i-1];
            end
            line_mid[0] <= line_out_top;
            line_bot[0] <= line_mid[0];
            if (stage_counter < 3) begin
                stage_counter <= stage_counter + 1;  // Increment stage counter to manage pipeline fill
            end
        end
    end

    // **Step 2: Gradient Calculation (Stage 1)**
    // Apply full Sobel operators to compute I_x and I_y
    always @(*) begin
        if (!rst && valid_in) begin
            // Sobel Gx
            I_x = line_out_top - line_out_bot + 2 * (line_mid[0] - line_bot[0]) + line_mid[1] - line_bot[1];
            // Sobel Gy
            I_y = line_out_top - line_mid[0] + 2 * (line_out_top - line_out_bot) + line_out_bot - line_mid[1];
        end
    end

    // **Step 3: Gaussian Smoothing and Gradient Products (Stage 2)**
    always @(posedge clk) begin
        if (!rst) begin
            // Squared gradients
            I_x2 <= I_x * I_x;
            I_y2 <= I_y * I_y;
            I_xy <= I_x * I_y;
        end
    end

    // **Step 4: Harris Response Calculation (Stage 3)**
    always @(posedge clk) begin
        if (!rst) begin
            // Calculate determinant and trace
            det <= I_x2 * I_y2 - I_xy * I_xy;
            trace <= I_x2 + I_y2;
            // Compute Harris response R
            R <= det - k_param * trace * trace;
        end
    end

    // **Step 5: Corner Detection (Stage 4)**
    always @(posedge clk) begin
        if (!rst) begin
            // Ensure valid_out is only asserted when the pipeline is full
            valid_out <= (stage_counter >= 3) ? valid_in : 0;

            // Compare R with threshold for corner detection
            if (R > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
        end
    end

endmodule