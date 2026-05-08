// Define the module and its parameters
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
    output reg is_corner, // Fix: changed from wire to reg
    output reg valid_out  // Fix: changed from wire to reg
);

// Step 1: Define the module and its parameters
// (Already defined above)

// Step 2: Implement Stage 1 - Gradient Computation
// Define the Sobel operators for gradient computation: Gx and Gy
reg [PIXEL_W-1:0] pixel_buffer[2:0]; // Line buffer for gradient computation
reg [GRAD_W-1:0] I_x, I_y; // Gradients
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize pixel buffer
        for (int i = 0; i < 3; i++) begin
            pixel_buffer[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift pixel buffer
        pixel_buffer[0] <= pixel_in;
        pixel_buffer[1] <= pixel_buffer[0];
        pixel_buffer[2] <= pixel_buffer[1];
    end
end

// Compute I_x and I_y using the Sobel operators
always @(posedge clk) begin
    // Gx = [-1 0 +1; -2 0 +2; -1 0 +1]
    I_x <= -pixel_buffer[0] + pixel_buffer[2] - 2*pixel_buffer[1] + 2*pixel_buffer[2] - pixel_buffer[0] + pixel_buffer[2];
    // Gy = [-1 -2 -1; 0 0 0; +1 +2 +1]
    I_y <= -pixel_buffer[0] - 2*pixel_buffer[0] - pixel_buffer[0] + pixel_buffer[2] + 2*pixel_buffer[2] + pixel_buffer[2];
end

// Step 3: Implement Stage 2 - Gaussian Smoothing
// Define the 3x3 stencil filter for Gaussian smoothing
reg [GRAD_W-1:0] I_x2, I_y2, I_xy; // Smoothed gradients
reg [2:0] pixel_buffer_smooth[2:0]; // Line buffer for smoothing
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Initialize pixel buffer for smoothing
        for (int i = 0; i < 3; i++) begin
            pixel_buffer_smooth[i] <= 0;
        end
    end else if (valid_in) begin
        // Shift pixel buffer for smoothing
        pixel_buffer_smooth[0] <= pixel_in;
        pixel_buffer_smooth[1] <= pixel_buffer_smooth[0];
        pixel_buffer_smooth[2] <= pixel_buffer_smooth[1];
    end
end

// Compute I_x², I_y², and I_x·I_y using the gradients from Stage 1
always @(posedge clk) begin
    // Apply Gaussian smoothing filter to I_x, I_y
    I_x2 <= (I_x + pixel_buffer_smooth[1] + pixel_buffer_smooth[2]) / 3;
    I_y2 <= (I_y + pixel_buffer_smooth[1] + pixel_buffer_smooth[2]) / 3;
    I_xy <= (I_x * I_y + pixel_buffer_smooth[1] * pixel_buffer_smooth[2] + pixel_buffer_smooth[2] * pixel_buffer_smooth[1]) / 3;
end

// Step 4: Implement Stage 3 - Pointwise Arithmetic
// Compute determinant and trace of the matrix M
reg [RESP_W-1:0] det, trace; // Determinant and trace
always @(posedge clk) begin
    det <= I_x2 * I_y2 - I_xy * I_xy;
    trace <= I_x2 + I_y2;
end

// Step 5: Implement Stage 4 - Pointwise Decision
// Compare the computed R value with the threshold
reg [RESP_W-1:0] R; // Harris response
always @(posedge clk) begin
    R <= det - k_param * trace * trace;
    if (R > threshold) begin
        is_corner <= 1; // Fix: now a reg, can be assigned a value
    end else begin
        is_corner <= 0; // Fix: now a reg, can be assigned a value
    end
end

// Step 6: Implement the pipeline and streaming interfaces
// Connect the stages in a pipelined manner to process one pixel per cycle
always @(posedge clk) begin
    valid_out <= valid_in; // Fix: now a reg, can be assigned a value
end

endmodule

// Helper module for Gaussian smoothing
module gaussian_smoothing #(
    parameter FILTER_SIZE = 3
) (
    input clk,
    input [FILTER_SIZE-1:0] pixel_in,
    output reg [FILTER_SIZE-1:0] pixel_out // Fix: changed from wire to reg
);
reg [FILTER_SIZE-1:0] pixel_buffer[2:0]; // Line buffer for smoothing
always @(posedge clk) begin
    // Shift pixel buffer for smoothing
    pixel_buffer[0] <= pixel_in;
    pixel_buffer[1] <= pixel_buffer[0];
    pixel_buffer[2] <= pixel_buffer[1];
    // Apply Gaussian smoothing filter
    pixel_out <= (pixel_buffer[0] + pixel_buffer[1] + pixel_buffer[2]) / 3; // Fix: now a reg, can be assigned a value
end
endmodule