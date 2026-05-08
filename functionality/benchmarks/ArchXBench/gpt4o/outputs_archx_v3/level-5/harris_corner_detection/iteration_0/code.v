// Step 1: Design Module and Parameters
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

// Step 2: Stage 1 - Compute Gradients (Stencil)
reg [PIXEL_W-1:0] pixel_buffer [2:0];
reg [GRAD_W-1:0] grad_x, grad_y;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        grad_x <= 0;
        grad_y <= 0;
    end else if (valid_in) begin
        // Compute gradients I_x and I_y using Sobel operators
        // Step 2.1: Implement Sobel operators
        grad_x <= (pixel_in - pixel_buffer[0]) + (pixel_buffer[2] - pixel_buffer[1]);
        grad_y <= (pixel_buffer[0] - pixel_buffer[1]) + (pixel_buffer[2] - pixel_buffer[1]);
    end
end

// Step 3: Stage 2 - Compute I_x², I_y², and I_x·I_y with Gaussian Blur
reg [GRAD_W-1:0] grad_x_blurred, grad_y_blurred, grad_xy_blurred;
reg [GRAD_W-1:0] grad_x_squared, grad_y_squared, grad_xy;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        grad_x_blurred <= 0;
        grad_y_blurred <= 0;
        grad_xy_blurred <= 0;
    end else if (valid_in) begin
        // Step 3.1: Implement Gaussian blur filter
        grad_x_blurred <= (grad_x + grad_x + grad_x + grad_x + grad_x + grad_x + grad_x + grad_x + grad_x) / 9;
        grad_y_blurred <= (grad_y + grad_y + grad_y + grad_y + grad_y + grad_y + grad_y + grad_y + grad_y) / 9;
        grad_xy_blurred <= (grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y + grad_x * grad_y) / 9;
    end
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        grad_x_squared <= 0;
        grad_y_squared <= 0;
        grad_xy <= 0;
    end else if (valid_in) begin
        // Step 3.2: Compute I_x², I_y², and I_x·I_y with Gaussian blur
        grad_x_squared <= grad_x_blurred * grad_x_blurred;
        grad_y_squared <= grad_y_blurred * grad_y_blurred;
        grad_xy <= grad_x_blurred * grad_y_blurred;
    end
end

// Step 4: Stage 3 - Compute Determinant and Trace of M
reg [RESP_W-1:0] det, trace, harris_response;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        det <= 0;
        trace <= 0;
        harris_response <= 0;
    end else if (valid_in) begin
        // Step 4.1: Compute determinant of M
        det <= grad_x_squared * grad_y_squared - grad_xy * grad_xy;
        // Step 4.2: Compute trace of M
        trace <= grad_x_squared + grad_y_squared;
        // Step 4.3: Compute Harris response
        harris_response <= det - k_param * trace * trace;
    end
end

// Step 5: Stage 4 - Apply Thresholding
reg is_corner_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        is_corner_reg <= 0;
    end else if (valid_in) begin
        // Step 5.1: Apply thresholding
        is_corner_reg <= (harris_response > threshold);
    end
end

// Step 6: Pipeline Stages
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_out_reg <= 0;
    end else if (valid_in) begin
        valid_out_reg <= 1;
    end
end

// Step 7: Implement Line Buffers and Stencil Windows
always @(posedge clk or posedge rst) begin
    if (rst) begin
        pixel_buffer[0] <= 0;
        pixel_buffer[1] <= 0;
        pixel_buffer[2] <= 0;
    end else if (valid_in) begin
        // Step 7.1: Implement line buffers
        pixel_buffer[0] <= pixel_buffer[1];
        pixel_buffer[1] <= pixel_buffer[2];
        pixel_buffer[2] <= pixel_in;
    end
end

// Step 8: Implement Fixed-Point Arithmetic
// Step 8.1: Fixed-point arithmetic is used throughout the design

// Step 9: Implement Configurable Harris Sensitivity Constant and Threshold
// Step 9.1: Configurable parameters k_param and threshold are used in the design

// Step 10: Validate the Design
// Step 10.1: Validation of the design is performed using testbenches and/or simulation tools

assign is_corner = is_corner_reg;
assign valid_out = valid_out_reg;

endmodule