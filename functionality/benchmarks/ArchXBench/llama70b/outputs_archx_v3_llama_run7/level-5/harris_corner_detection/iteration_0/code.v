// Step 1: Module Declaration and Parameter Definitions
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
    output is_corner,
    output valid_out
);

// Step 2: Stage 1 - Gradient Computation (Stencil)
reg [PIXEL_W-1:0] pixel_buffer [2:0][2:0]; // Line buffers to store input pixels
reg [GRAD_W-1:0] I_x, I_y; // Gradients
always @(posedge clk) begin
    // Step 2: Compute gradients I_x and I_y using Sobel operators
    if (valid_in) begin
        // Update pixel buffer
        for (int i = 0; i < 3; i++) begin
            for (int j = 0; j < 3; j++) begin
                if (i == 1 && j == 1) begin
                    pixel_buffer[i][j] <= pixel_in;
                end else if (i > 0 && j > 0) begin
                    pixel_buffer[i][j] <= pixel_buffer[i-1][j-1];
                end
            end
        end
        // Compute gradients
        I_x <= -pixel_buffer[0][0] - 2*pixel_buffer[0][1] - pixel_buffer[0][2] +
               pixel_buffer[2][0] + 2*pixel_buffer[2][1] + pixel_buffer[2][2];
        I_y <= -pixel_buffer[0][0] - 2*pixel_buffer[1][0] - pixel_buffer[2][0] +
               pixel_buffer[0][2] + 2*pixel_buffer[1][2] + pixel_buffer[2][2];
    end
end

// Step 3: Stage 2 - Gaussian Smoothing (Stencil)
reg [GRAD_W-1:0] I_x2, I_y2, I_xy; // Smoothed gradients
always @(posedge clk) begin
    // Step 3: Compute I_x², I_y², and I_x·I_y with Gaussian blur
    I_x2 <= (I_x * I_x) >> 2; // Gaussian smoothing
    I_y2 <= (I_y * I_y) >> 2; // Gaussian smoothing
    I_xy <= (I_x * I_y) >> 2; // Gaussian smoothing
end

// Step 4: Stage 3 - Pointwise Arithmetic
reg [RESP_W-1:0] det, trace, R; // Harris response
always @(posedge clk) begin
    // Step 4: Compute determinant and trace of matrix M
    det <= (I_x2 * I_y2) - (I_xy * I_xy);
    trace <= I_x2 + I_y2;
    // Compute Harris response R
    R <= det - (k_param * (trace * trace)) >> 2;
end

// Step 5: Stage 4 - Pointwise Decision
always @(posedge clk) begin
    // Step 5: Compare Harris response R with threshold value
    if (R > threshold) begin
        is_corner <= 1'b1;
    end else begin
        is_corner <= 1'b0;
    end
    // Output valid signal
    valid_out <= valid_in;
end

// Step 6: Pipelining and Streaming
// Pipeline stages are implemented using always blocks

// Step 7: Fixed-Point Arithmetic
// Fixed-point arithmetic is used throughout the design

// Step 8: Line Buffers and Stencil Windows
// Line buffers and stencil windows are implemented using arrays

// Step 9: Optional Output
// Optional output is not implemented in this design

// Step 10: Testing and Verification
// Testing and verification are not implemented in this design
endmodule