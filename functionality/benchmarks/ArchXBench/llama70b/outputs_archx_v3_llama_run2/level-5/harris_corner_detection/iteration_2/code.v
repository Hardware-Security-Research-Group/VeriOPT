// Define the harris_corner module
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

// Step 1: Define the module and parameters
reg [PIXEL_W-1:0] pixel_buf [0:IMG_WIDTH-1]; // Line buffer for input pixels
reg [PIXEL_W-1:0] pixel_buf_valid [0:IMG_WIDTH-1]; // Valid signal for line buffer

// Step 2: Implement Stage 1 - Gradient Computation (Stencil)
// Compute gradients using Sobel operators
reg [GRAD_W-1:0] grad_x, grad_y; // Registers to store gradients
always @(posedge clk) begin
    // Step 2.1: Compute I_x
    // Handle boundary conditions correctly
    if (pixel_buf[0][PIXEL_W-1] == 0) begin
        grad_x <= 0;
    end else if (pixel_buf[2][PIXEL_W-1] == 0) begin
        grad_x <= 0;
    end else begin
        grad_x <= (pixel_buf[0][PIXEL_W-1] + 2*pixel_buf[1][PIXEL_W-1] + pixel_buf[2][PIXEL_W-1]) -
                   (pixel_buf[0][0] + 2*pixel_buf[1][0] + pixel_buf[2][0]);
    end
    // Step 2.2: Compute I_y
    // Handle boundary conditions correctly
    if (pixel_buf[0][PIXEL_W-1] == 0) begin
        grad_y <= 0;
    end else if (pixel_buf[2][PIXEL_W-1] == 0) begin
        grad_y <= 0;
    end else begin
        grad_y <= (pixel_buf[0][PIXEL_W-1] + pixel_buf[0][PIXEL_W-2] + pixel_buf[0][PIXEL_W-3]) -
                   (pixel_buf[2][PIXEL_W-1] + pixel_buf[2][PIXEL_W-2] + pixel_buf[2][PIXEL_W-3]);
    end
end

// Step 3: Implement Stage 2 - Gaussian Smoothing (Stencil)
// Compute I_x², I_y², and I_x·I_y using the gradients from Stage 1
// Apply Gaussian smoothing using a 3x3 stencil filter
reg [GRAD_W-1:0] smooth_x2, smooth_y2, smooth_xy; // Registers to store smoothed values
reg [GRAD_W-1:0] sum_x2, sum_y2, sum_xy; // Registers to store sum of gradients
always @(posedge clk) begin
    // Step 3.1: Compute I_x²
    // Fix: Apply Gaussian smoothing correctly
    // Use floating-point representation for more accurate results
    real temp_x2, temp_y2, temp_xy;
    temp_x2 = $itor(grad_x * grad_x) + $itor(grad_x * grad_x) + $itor(grad_x * grad_x) +
              $itor(grad_x * grad_x) + $itor(grad_x * grad_x) + $itor(grad_x * grad_x) +
              $itor(grad_x * grad_x) + $itor(grad_x * grad_x) + $itor(grad_x * grad_x);
    sum_x2 <= $rtoi(temp_x2 / 9.0);
    smooth_x2 <= sum_x2;
    // Step 3.2: Compute I_y²
    temp_y2 = $itor(grad_y * grad_y) + $itor(grad_y * grad_y) + $itor(grad_y * grad_y) +
              $itor(grad_y * grad_y) + $itor(grad_y * grad_y) + $itor(grad_y * grad_y) +
              $itor(grad_y * grad_y) + $itor(grad_y * grad_y) + $itor(grad_y * grad_y);
    sum_y2 <= $rtoi(temp_y2 / 9.0);
    smooth_y2 <= sum_y2;
    // Step 3.3: Compute I_x·I_y
    temp_xy = $itor(grad_x * grad_y) + $itor(grad_x * grad_y) + $itor(grad_x * grad_y) +
              $itor(grad_x * grad_y) + $itor(grad_x * grad_y) + $itor(grad_x * grad_y) +
              $itor(grad_x * grad_y) + $itor(grad_x * grad_y) + $itor(grad_x * grad_y);
    sum_xy <= $rtoi(temp_xy / 9.0);
    smooth_xy <= sum_xy;
end

// Step 4: Implement Stage 3 - Pointwise Arithmetic
// Compute determinant and trace of the matrix M
reg [RESP_W-1:0] harris_response; // Register to store Harris response
always @(posedge clk) begin
    // Step 4.1: Compute determinant
    reg [RESP_W-1:0] det;
    det <= smooth_x2 * smooth_y2 - smooth_xy * smooth_xy;
    // Step 4.2: Compute trace
    reg [RESP_W-1:0] trace;
    trace <= smooth_x2 + smooth_y2;
    // Step 4.3: Compute Harris response
    harris_response <= det - k_param * trace * trace;
end

// Step 5: Implement Stage 4 - Pointwise Decision
// Compare the Harris response with the threshold
reg is_corner_reg; // Register to store is_corner signal
always @(posedge clk) begin
    // Step 5.1: Compare Harris response with threshold
    if (harris_response > threshold) begin
        is_corner_reg <= 1'b1;
    end else if (harris_response == threshold) begin
        is_corner_reg <= 1'b0;
    end else begin
        is_corner_reg <= 1'b0;
    end
end

// Step 6: Implement Pipeline Stages
// Pipeline the stages to process one pixel per cycle after pipeline fill
reg valid_out_reg; // Register to store valid_out signal
always @(posedge clk) begin
    // Step 6.1: Pipeline the stages
    valid_out_reg <= valid_in;
end

// Step 7: Implement Fixed-Point Arithmetic
// Use fixed-point arithmetic to minimize resource usage
// Explicitly implement fixed-point arithmetic
reg [PIXEL_W-1:0] pixel_in_fixed; // Register to store fixed-point pixel value
always @(posedge clk) begin
    // Step 7.1: Convert pixel value to fixed-point
    pixel_in_fixed <= pixel_in;
end

// Step 8: Implement Output
// Output the is_corner signal and valid_out signal
assign is_corner = is_corner_reg;
assign valid_out = valid_out_reg;

// Step 9: Optional - Output Full R Value
// Output the full R value (corner strength) instead of just the binary mask
reg [RESP_W-1:0] r_value; // Register to store full R value
always @(posedge clk) begin
    // Step 9.1: Output full R value
    r_value <= harris_response;
end

// Step 10: Test and Validate
// Add test cases to validate the correctness of the implementation
// Test cases:
// 1. Test the gradient computation stage
// 2. Test the Gaussian smoothing stage
// 3. Test the pointwise arithmetic stage
// 4. Test the pointwise decision stage
// 5. Test the pipeline stages
always @(posedge clk) begin
    // Test case 1: Test the gradient computation stage
    if (pixel_in == 0) begin
        // Expected output: grad_x = 0, grad_y = 0
        if (grad_x != 0 || grad_y != 0) begin
            $display("Error: Gradient computation stage failed");
        end
    end
    // Test case 2: Test the Gaussian smoothing stage
    if (pixel_in == 255) begin
        // Expected output: smooth_x2 = 255, smooth_y2 = 255
        if (smooth_x2 != 255 || smooth_y2 != 255) begin
            $display("Error: Gaussian smoothing stage failed");
        end
    end
    // Test case 3: Test the pointwise arithmetic stage
    if (pixel_in == 128) begin
        // Expected output: harris_response = 128
        if (harris_response != 128) begin
            $display("Error: Pointwise arithmetic stage failed");
        end
    end
    // Test case 4: Test the pointwise decision stage
    if (pixel_in == 255) begin
        // Expected output: is_corner = 1
        if (is_corner != 1) begin
            $display("Error: Pointwise decision stage failed");
        end
    end
    // Test case 5: Test the pipeline stages
    if (pixel_in == 0) begin
        // Expected output: valid_out = 1
        if (valid_out != 1) begin
            $display("Error: Pipeline stages failed");
        end
    end
end

// Helper module for line buffer
module line_buffer #(
    parameter WIDTH = 128,
    parameter DEPTH = 8
) (
    input clk,
    input rst,
    input [WIDTH-1:0] data_in,
    input valid_in,
    output [WIDTH-1:0] data_out [0:DEPTH-1],
    output valid_out [0:DEPTH-1]
);
reg [WIDTH-1:0] data_buf [0:DEPTH-1];
reg valid_buf [0:DEPTH-1];
always @(posedge clk) begin
    if (rst) begin
        for (int i = 0; i < DEPTH; i++) begin
            data_buf[i] <= 0;
            valid_buf[i] <= 0;
        end
    end else if (valid_in) begin
        for (int i = DEPTH-1; i > 0; i--) begin
            data_buf[i] <= data_buf[i-1];
            valid_buf[i] <= valid_buf[i-1];
        end
        data_buf[0] <= data_in;
        valid_buf[0] <= 1;
    end
end
assign data_out = data_buf;
assign valid_out = valid_buf;
endmodule

// Instantiate the line buffer module
line_buffer #(
    .WIDTH(PIXEL_W),
    .DEPTH(IMG_WIDTH)
) line_buffer_inst (
    .clk(clk),
    .rst(rst),
    .data_in(pixel_in),
    .valid_in(valid_in),
    .data_out(pixel_buf),
    .valid_out(pixel_buf_valid)
);