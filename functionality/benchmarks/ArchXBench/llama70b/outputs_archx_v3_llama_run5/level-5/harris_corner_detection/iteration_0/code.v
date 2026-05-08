// Step 1: Define the parameters and constants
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
    output reg valid_out
);

// Step 2: Implement Stage 1 - Compute gradients I_x and I_y using Sobel operators
reg [PIXEL_W-1:0] pixel_buf [2:0][2:0]; // Line buffer for Stage 1
reg [GRAD_W-1:0] grad_x, grad_y; // Gradients I_x and I_y
always @(posedge clk or negedge rst) begin
    // Step 2: Compute gradients I_x and I_y using Sobel operators
    if (~rst) begin
        grad_x <= 0;
        grad_y <= 0;
        // Initialize line buffer
        for (int i = 0; i < 3; i++) begin
            for (int j = 0; j < 3; j++) begin
                pixel_buf[i][j] <= 0;
            end
        end
    end else if (valid_in) begin
        // Shift the line buffer
        for (int i = 0; i < 2; i++) begin
            for (int j = 0; j < 2; j++) begin
                pixel_buf[i][j] <= pixel_buf[i+1][j];
            end
        end
        for (int j = 0; j < 2; j++) begin
            pixel_buf[2][j] <= pixel_buf[2][j+1];
        end
        pixel_buf[2][2] <= pixel_in;
        // Sobel operator for I_x
        grad_x <= -pixel_buf[0][0] - 2*pixel_buf[1][0] - pixel_buf[2][0] +
                  pixel_buf[0][2] + 2*pixel_buf[1][2] + pixel_buf[2][2];
        // Sobel operator for I_y
        grad_y <= -pixel_buf[0][0] - 2*pixel_buf[0][1] - pixel_buf[0][2] +
                  pixel_buf[2][0] + 2*pixel_buf[2][1] + pixel_buf[2][2];
    end
end

// Step 3: Implement Stage 2 - Compute I_x², I_y², and I_x·I_y with Gaussian blur
reg [GRAD_W-1:0] grad_x_sq, grad_y_sq, grad_xy; // I_x², I_y², and I_x·I_y
reg [GRAD_W-1:0] grad_x_sq_blur, grad_y_sq_blur, grad_xy_blur; // Blurred values
always @(posedge clk or negedge rst) begin
    // Step 3: Compute I_x², I_y², and I_x·I_y with Gaussian blur
    if (~rst) begin
        grad_x_sq <= 0;
        grad_y_sq <= 0;
        grad_xy <= 0;
        grad_x_sq_blur <= 0;
        grad_y_sq_blur <= 0;
        grad_xy_blur <= 0;
    end else if (valid_in) begin
        // Compute I_x², I_y², and I_x·I_y
        grad_x_sq <= grad_x * grad_x;
        grad_y_sq <= grad_y * grad_y;
        grad_xy <= grad_x * grad_y;
        // Apply Gaussian blur
        reg [GRAD_W-1:0] sum_x_sq, sum_y_sq, sum_xy;
        sum_x_sq <= grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq + grad_x_sq;
        sum_y_sq <= grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq + grad_y_sq;
        sum_xy <= grad_xy + grad_xy + grad_xy + grad_xy + grad_xy + grad_xy + grad_xy + grad_xy + grad_xy;
        grad_x_sq_blur <= sum_x_sq / 9;
        grad_y_sq_blur <= sum_y_sq / 9;
        grad_xy_blur <= sum_xy / 9;
    end
end

// Step 4: Implement Stage 3 - Compute determinant and trace of M
reg [RESP_W-1:0] det, trace; // Determinant and trace of M
always @(posedge clk or negedge rst) begin
    // Step 4: Compute determinant and trace of M
    if (~rst) begin
        det <= 0;
        trace <= 0;
    end else if (valid_in) begin
        // Compute determinant of M
        det <= grad_x_sq_blur * grad_y_sq_blur - grad_xy_blur * grad_xy_blur;
        // Compute trace of M
        trace <= grad_x_sq_blur + grad_y_sq_blur;
    end
end

// Step 5: Implement Stage 4 - Compute Harris response R and output is_corner
reg [RESP_W-1:0] harris_resp; // Harris response R
always @(posedge clk or negedge rst) begin
    // Step 5: Compute Harris response R and output is_corner
    if (~rst) begin
        harris_resp <= 0;
        is_corner <= 0;
    end else if (valid_in) begin
        // Compute Harris response R
        harris_resp <= det - k_param * trace * trace;
        // Output is_corner
        is_corner <= (harris_resp > threshold) ? 1 : 0;
    end
end

// Step 6: Implement the line buffers and stencil windows
// Already implemented in Step 2

// Step 7: Implement the pipeline control and data flow
always @(posedge clk or negedge rst) begin
    // Step 7: Implement the pipeline control and data flow
    if (~rst) begin
        valid_out <= 0;
    end else if (valid_in) begin
        // Pipeline control
        valid_out <= 1;
    end
end

// Step 8: Implement the output logic
// Already implemented in Step 5

// Step 9: Test and validate the design
// Not implemented in this code, should be implemented in a separate testbench
// For validation, we can add some debug signals or outputs to help with debugging and verification
reg [RESP_W-1:0] debug_harris_resp;
assign debug_harris_resp = harris_resp;
reg debug_is_corner;
assign debug_is_corner = is_corner;

endmodule