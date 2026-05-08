// Step 1: Define the Module and Parameters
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

// Step 2: Stage 1 - Gradient Computation
// Compute gradients using Sobel operator
reg [PIXEL_W-1:0] pixel_buf [2:0];
reg [GRAD_W-1:0] I_x, I_y;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset pixel buffers
        pixel_buf[0] <= 0;
        pixel_buf[1] <= 0;
        pixel_buf[2] <= 0;
    end else if (valid_in) begin
        // Shift pixel buffers
        pixel_buf[0] <= pixel_in;
        pixel_buf[1] <= pixel_buf[0];
        pixel_buf[2] <= pixel_buf[1];
    end
end

// Step 2: Stage 1 - Gradient Computation (continued)
// Compute gradients using Sobel operator
reg [GRAD_W-1:0] Gx, Gy;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset gradients
        Gx <= 0;
        Gy <= 0;
    end else begin
        // Compute gradients
        Gx <= (pixel_buf[2] - pixel_buf[0]) + (pixel_buf[1] - pixel_buf[0]);
        Gy <= (pixel_buf[2] - pixel_buf[0]) + (pixel_buf[1] - pixel_buf[0]);
    end
end

// Step 3: Stage 2 - Gaussian Smoothing
// Apply Gaussian smoothing to gradients
reg [GRAD_W-1:0] I_x_smooth, I_y_smooth;
reg [GRAD_W-1:0] I_x_buf [2:0], I_y_buf [2:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset smoothing buffers
        I_x_buf[0] <= 0;
        I_x_buf[1] <= 0;
        I_x_buf[2] <= 0;
        I_y_buf[0] <= 0;
        I_y_buf[1] <= 0;
        I_y_buf[2] <= 0;
    end else begin
        // Shift smoothing buffers
        I_x_buf[0] <= Gx;
        I_x_buf[1] <= I_x_buf[0];
        I_x_buf[2] <= I_x_buf[1];
        I_y_buf[0] <= Gy;
        I_y_buf[1] <= I_y_buf[0];
        I_y_buf[2] <= I_y_buf[1];
    end
end

// Step 3: Stage 2 - Gaussian Smoothing (continued)
// Apply Gaussian smoothing to gradients
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset smoothed gradients
        I_x_smooth <= 0;
        I_y_smooth <= 0;
    end else begin
        // Compute smoothed gradients
        I_x_smooth <= (I_x_buf[0] + I_x_buf[1] + I_x_buf[2]) / 3;
        I_y_smooth <= (I_y_buf[0] + I_y_buf[1] + I_y_buf[2]) / 3;
    end
end

// Step 4: Stage 3 - Determinant and Trace Computation
// Compute determinant and trace
reg [RESP_W-1:0] det, trace;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset determinant and trace
        det <= 0;
        trace <= 0;
    end else begin
        // Compute determinant and trace
        det <= I_x_smooth * I_y_smooth - (I_x_smooth * I_y_smooth);
        trace <= I_x_smooth * I_x_smooth + I_y_smooth * I_y_smooth;
    end
end

// Step 5: Stage 4 - Corner Response Computation
// Compute Harris response
reg [RESP_W-1:0] R;
reg is_corner_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset Harris response and corner detection
        R <= 0;
        is_corner_reg <= 0;
    end else begin
        // Compute Harris response
        R <= det - k_param * trace * trace;
        is_corner_reg <= (R > threshold);
    end
end

// Step 6: Pipelining and Streaming
// Update valid signal
reg valid_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset valid signal
        valid_reg <= 0;
    end else begin
        // Update valid signal
        valid_reg <= valid_in;
    end
end

// Step 7: Fixed-Point Arithmetic
// Use fixed-point arithmetic for calculations
parameter FIXED_POINT_W = 16;
parameter FIXED_POINT_F = 8;
reg [FIXED_POINT_W-1:0] I_x_fixed, I_y_fixed;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset fixed-point gradients
        I_x_fixed <= 0;
        I_y_fixed <= 0;
    end else begin
        // Compute fixed-point gradients
        I_x_fixed <= I_x_smooth * (1 << FIXED_POINT_F);
        I_y_fixed <= I_y_smooth * (1 << FIXED_POINT_F);
    end
end

// Step 8: Optional Output - Corner Strength
// Output corner strength
reg [RESP_W-1:0] corner_strength;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset corner strength
        corner_strength <= 0;
    end else begin
        // Compute corner strength
        corner_strength <= R;
    end
end

// Output assignments
assign is_corner = is_corner_reg;
assign valid_out = valid_reg;

endmodule