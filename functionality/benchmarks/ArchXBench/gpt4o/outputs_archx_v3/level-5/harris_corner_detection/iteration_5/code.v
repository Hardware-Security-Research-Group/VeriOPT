`timescale 1ns/1ns

// Module for Line Buffer
module line_buffer #(
    parameter IMG_WIDTH = 128,
    parameter PIXEL_W = 8
)(
    input clk,
    input rst,
    input [PIXEL_W-1:0] pixel_in,
    input valid_in,
    output reg [PIXEL_W-1:0] line_out [2:0][IMG_WIDTH-1:0]
);
    reg [PIXEL_W-1:0] buffer_0 [IMG_WIDTH-1:0];
    reg [PIXEL_W-1:0] buffer_1 [IMG_WIDTH-1:0];
    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize each element to zero
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                buffer_0[i] <= 0;
                buffer_1[i] <= 0;
                line_out[0][i] <= 0;
                line_out[1][i] <= 0;
                line_out[2][i] <= 0;
            end
        end else if (valid_in) begin
            // Fix: Iterate over each element to update line buffers
            for (i = 0; i < IMG_WIDTH; i = i + 1) begin
                line_out[2][i] <= buffer_1[i];
                line_out[1][i] <= buffer_0[i];
                line_out[0][i] <= pixel_in;
                buffer_1[i] <= buffer_0[i];
                buffer_0[i] <= pixel_in;
            end
        end
    end
endmodule

// Module for Harris Corner Detector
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
    output reg is_corner,
    output reg valid_out
);

    // Stage 1: Compute Image Gradients
    // Instantiate line buffer
    reg [PIXEL_W-1:0] line_buffer_out [2:0][IMG_WIDTH-1:0];
    line_buffer #(IMG_WIDTH, PIXEL_W) lb (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .line_out(line_buffer_out)
    );

    // Intermediate variables for gradient calculation
    reg signed [GRAD_W-1:0] Ix, Iy;
    reg signed [2*GRAD_W-1:0] Ix2, Iy2, IxIy;

    // Valid signal registers for each stage
    reg valid_stage1, valid_stage2, valid_stage3;

    // Debugging and Monitoring Signals
    reg [31:0] debug_counter; // Debug counter to track cycles

    // Stage 2: Compute Gradient Products and Apply Gaussian Smoothing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            Ix <= 0;
            Iy <= 0;
            Ix2 <= 0;
            Iy2 <= 0;
            IxIy <= 0;
            valid_stage1 <= 0; // Fix: Ensure valid signal progresses stage by stage
            debug_counter <= 0; // Initialize debug counter
        end else if (valid_in) begin
            // Compute gradients using Sobel operators
            Ix <= (-1 * line_buffer_out[0][1] + 1 * line_buffer_out[2][1]) +
                  (-2 * line_buffer_out[0][0] + 2 * line_buffer_out[2][0]) +
                  (-1 * line_buffer_out[0][2] + 1 * line_buffer_out[2][2]);

            Iy <= (-1 * line_buffer_out[0][0] + 1 * line_buffer_out[0][2]) +
                  (-2 * line_buffer_out[1][0] + 2 * line_buffer_out[1][2]) +
                  (-1 * line_buffer_out[2][0] + 1 * line_buffer_out[2][2]);

            // Compute gradient products
            Ix2 <= Ix * Ix;
            Iy2 <= Iy * Iy;
            IxIy <= Ix * Iy;

            valid_stage1 <= 1; // Indicate that stage 1 has valid data
            debug_counter <= debug_counter + 1; // Increment debug counter
        end
    end

    // Stage 3: Compute Harris Response
    reg signed [RESP_W-1:0] det, trace, R;
    reg signed [RESP_W-1:0] R_delayed; // Additional register for delay

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            det <= 0;
            trace <= 0;
            R <= 0;
            R_delayed <= 0; // Initialize additional delay register
            is_corner <= 0;
            valid_stage2 <= 0; // Fix: Ensure valid signal progresses stage by stage
        end else if (valid_stage1) begin
            // Calculate determinant and trace
            det <= Ix2 * Iy2 - IxIy * IxIy;
            trace <= Ix2 + Iy2;

            // Calculate Harris response R
            R <= det - (k_param * (trace * trace));
            R_delayed <= R; // Delay R for one additional cycle

            valid_stage2 <= 1; // Indicate that stage 2 has valid data
        end
    end

    // Stage 4: Apply Threshold to Determine Corners
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            is_corner <= 0;
            valid_out <= 0; // Fix: Ensure valid signal progresses stage by stage
        end else if (valid_stage2) begin
            // Apply threshold
            if (R_delayed > threshold) begin
                is_corner <= 1;
            end else begin
                is_corner <= 0;
            end
            valid_out <= 1; // Indicate that the output is valid
        end
    end

    // Debug output to monitor progress
    always @(posedge clk) begin
        if (~rst) begin
            // Example debug output: display cycle count every 1000 cycles
            if (debug_counter % 1000 == 0) begin
                $display("Cycle: %d, Valid_out: %b, Is_Corner: %b", debug_counter, valid_out, is_corner);
            end
        end
    end

endmodule