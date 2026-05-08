// Step 1: Stencil Computation (Gradient Calculation)
module sobel_operator (
    input clk,
    input rst,
    input [7:0] pixel_in,
    input valid_in,
    output [15:0] I_x,
    output [15:0] I_y,
    output valid_out
);

    // Implement Sobel operators for computing gradients I_x and I_y
    reg [7:0] pixel_buffer [2:0][2:0];
    always @(posedge clk) begin
        if (!rst) begin
            for (int i = 0; i < 3; i++) begin
                for (int j = 0; j < 3; j++) begin
                    pixel_buffer[i][j] <= 8'd0;
                end
            end
        end else if (valid_in) begin
            pixel_buffer[0][0] <= pixel_in;
            pixel_buffer[0][1] <= pixel_buffer[0][0];
            pixel_buffer[0][2] <= pixel_buffer[0][1];
            pixel_buffer[1][0] <= pixel_buffer[0][0];
            pixel_buffer[1][1] <= pixel_buffer[0][1];
            pixel_buffer[1][2] <= pixel_buffer[0][2];
            pixel_buffer[2][0] <= pixel_buffer[1][0];
            pixel_buffer[2][1] <= pixel_buffer[1][1];
            pixel_buffer[2][2] <= pixel_buffer[1][2];
        end
    end

    // Compute gradients I_x and I_y using Sobel operators
    assign I_x = (pixel_buffer[0][2] - pixel_buffer[0][0]) + 2 * (pixel_buffer[1][2] - pixel_buffer[1][0]) + (pixel_buffer[2][2] - pixel_buffer[2][0]);
    assign I_y = (pixel_buffer[2][0] - pixel_buffer[0][0]) + 2 * (pixel_buffer[2][1] - pixel_buffer[0][1]) + (pixel_buffer[2][2] - pixel_buffer[0][2]);
    assign valid_out = valid_in;

endmodule

// Step 2: Stencil Computation (Gaussian Smoothing)
module gaussian_filter (
    input clk,
    input rst,
    input [15:0] I_x,
    input [15:0] I_y,
    input valid_in,
    output [15:0] I_x_smooth,
    output [15:0] I_y_smooth,
    output valid_out
);

    // Implement 3x3 Gaussian filter to smooth gradients I_x and I_y
    reg [15:0] I_x_buffer [2:0][2:0];
    reg [15:0] I_y_buffer [2:0][2:0];
    always @(posedge clk) begin
        if (!rst) begin
            for (int i = 0; i < 3; i++) begin
                for (int j = 0; j < 3; j++) begin
                    I_x_buffer[i][j] <= 16'd0;
                    I_y_buffer[i][j] <= 16'd0;
                end
            end
        end else if (valid_in) begin
            I_x_buffer[0][0] <= I_x;
            I_x_buffer[0][1] <= I_x_buffer[0][0];
            I_x_buffer[0][2] <= I_x_buffer[0][1];
            I_x_buffer[1][0] <= I_x_buffer[0][0];
            I_x_buffer[1][1] <= I_x_buffer[0][1];
            I_x_buffer[1][2] <= I_x_buffer[0][2];
            I_x_buffer[2][0] <= I_x_buffer[1][0];
            I_x_buffer[2][1] <= I_x_buffer[1][1];
            I_x_buffer[2][2] <= I_x_buffer[1][2];

            I_y_buffer[0][0] <= I_y;
            I_y_buffer[0][1] <= I_y_buffer[0][0];
            I_y_buffer[0][2] <= I_y_buffer[0][1];
            I_y_buffer[1][0] <= I_y_buffer[0][0];
            I_y_buffer[1][1] <= I_y_buffer[0][1];
            I_y_buffer[1][2] <= I_y_buffer[0][2];
            I_y_buffer[2][0] <= I_y_buffer[1][0];
            I_y_buffer[2][1] <= I_y_buffer[1][1];
            I_y_buffer[2][2] <= I_y_buffer[1][2];
        end
    end

    // Compute smoothed gradients I_x and I_y using Gaussian filter
    assign I_x_smooth = (I_x_buffer[0][0] + 2 * I_x_buffer[0][1] + I_x_buffer[0][2] + 2 * I_x_buffer[1][0] + 4 * I_x_buffer[1][1] + 2 * I_x_buffer[1][2] + I_x_buffer[2][0] + 2 * I_x_buffer[2][1] + I_x_buffer[2][2]) / 16;
    assign I_y_smooth = (I_y_buffer[0][0] + 2 * I_y_buffer[0][1] + I_y_buffer[0][2] + 2 * I_y_buffer[1][0] + 4 * I_y_buffer[1][1] + 2 * I_y_buffer[1][2] + I_y_buffer[2][0] + 2 * I_y_buffer[2][1] + I_y_buffer[2][2]) / 16;
    assign valid_out = valid_in;

endmodule

// Step 3: Pointwise Arithmetic (Determinant and Trace Calculation)
module determinant_trace (
    input clk,
    input rst,
    input [15:0] I_x_smooth,
    input [15:0] I_y_smooth,
    input valid_in,
    output [31:0] det,
    output [31:0] trace,
    output valid_out
);

    // Compute determinant and trace of the matrix M
    assign det = I_x_smooth * I_y_smooth - (I_x_smooth * I_y_smooth);
    assign trace = I_x_smooth + I_y_smooth;
    assign valid_out = valid_in;

endmodule

// Step 4: Pointwise Arithmetic (Harris Response Calculation)
module harris_response (
    input clk,
    input rst,
    input [31:0] det,
    input [31:0] trace,
    input [7:0] k_param,
    input valid_in,
    output [31:0] R,
    output valid_out
);

    // Compute Harris response R using determinant, trace, and k_param
    assign R = det - k_param * (trace * trace);
    assign valid_out = valid_in;

endmodule

// Step 5: Pointwise Decision (Corner Detection)
module corner_detection (
    input clk,
    input rst,
    input [31:0] R,
    input [31:0] threshold,
    input valid_in,
    output is_corner,
    output valid_out
);

    // Compare Harris response R with threshold
    assign is_corner = (R > threshold);
    assign valid_out = valid_in;

endmodule

// Step 6: Pipelining and Streaming Interface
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

    // Step 1: Stencil Computation (Gradient Calculation)
    wire [15:0] I_x;
    wire [15:0] I_y;
    wire valid_I_x;
    sobel_operator sobel_operator_inst (
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .I_x(I_x),
        .I_y(I_y),
        .valid_out(valid_I_x)
    );

    // Step 2: Stencil Computation (Gaussian Smoothing)
    wire [15:0] I_x_smooth;
    wire [15:0] I_y_smooth;
    wire valid_I_x_smooth;
    gaussian_filter gaussian_filter_inst (
        .clk(clk),
        .rst(rst),
        .I_x(I_x),
        .I_y(I_y),
        .valid_in(valid_I_x),
        .I_x_smooth(I_x_smooth),
        .I_y_smooth(I_y_smooth),
        .valid_out(valid_I_x_smooth)
    );

    // Step 3: Pointwise Arithmetic (Determinant and Trace Calculation)
    wire [31:0] det;
    wire [31:0] trace;
    wire valid_det;
    determinant_trace determinant_trace_inst (
        .clk(clk),
        .rst(rst),
        .I_x_smooth(I_x_smooth),
        .I_y_smooth(I_y_smooth),
        .valid_in(valid_I_x_smooth),
        .det(det),
        .trace(trace),
        .valid_out(valid_det)
    );

    // Step 4: Pointwise Arithmetic (Harris Response Calculation)
    wire [31:0] R;
    wire valid_R;
    harris_response harris_response_inst (
        .clk(clk),
        .rst(rst),
        .det(det),
        .trace(trace),
        .k_param(k_param),
        .valid_in(valid_det),
        .R(R),
        .valid_out(valid_R)
    );

    // Step 5: Pointwise Decision (Corner Detection)
    wire is_corner_wire;
    wire valid_out_wire;
    corner_detection corner_detection_inst (
        .clk(clk),
        .rst(rst),
        .R(R),
        .threshold(threshold),
        .valid_in(valid_R),
        .is_corner(is_corner_wire),
        .valid_out(valid_out_wire)
    );

    // Output corner detection result
    assign is_corner = is_corner_wire;
    assign valid_out = valid_out_wire;

endmodule