// Module to compute gradients using Sobel operators
module sobel_operator(
    input clk,
    input rst,
    input [7:0] pixel_in,
    input valid_in,
    output [15:0] Ix,
    output [15:0] Iy,
    output valid_out
);
    reg [7:0] line_buffer [2:0];
    reg [15:0] Ix_reg;
    reg [15:0] Iy_reg;
    always @(posedge clk or negedge rst) begin
        // Step 1: Implement the Sobel operators for computing gradients I_x and I_y
        if (!rst) begin
            line_buffer[0] <= 0;
            line_buffer[1] <= 0;
            line_buffer[2] <= 0;
            Ix_reg <= 0;
            Iy_reg <= 0;
        end else if (valid_in) begin
            line_buffer[0] <= line_buffer[1];
            line_buffer[1] <= line_buffer[2];
            line_buffer[2] <= pixel_in;
            // Compute I_x and I_y using the Sobel operators
            Ix_reg <= -line_buffer[0] - 2 * line_buffer[1] - line_buffer[2] + line_buffer[0] + 2 * line_buffer[1] + line_buffer[2];
            Iy_reg <= -line_buffer[0] - line_buffer[1] - line_buffer[2] + line_buffer[0] + line_buffer[1] + line_buffer[2];
        end
    end
    assign Ix = Ix_reg;
    assign Iy = Iy_reg;
    assign valid_out = valid_in;
endmodule

// Module to compute Gaussian blur
module gaussian_blur(
    input clk,
    input rst,
    input [15:0] Ix,
    input [15:0] Iy,
    input valid_in,
    output [15:0] Ix_blur,
    output [15:0] Iy_blur,
    output valid_out
);
    reg [15:0] Ix_reg;
    reg [15:0] Iy_reg;
    always @(posedge clk or negedge rst) begin
        // Step 2: Implement the Gaussian blur filter using a 3x3 stencil
        if (!rst) begin
            Ix_reg <= 0;
            Iy_reg <= 0;
        end else if (valid_in) begin
            // Compute I_x², I_y², and I_x·I_y using the blurred gradients
            Ix_reg <= (Ix + Ix + Ix) / 9;
            Iy_reg <= (Iy + Iy + Iy) / 9;
        end
    end
    assign Ix_blur = Ix_reg;
    assign Iy_blur = Iy_reg;
    assign valid_out = valid_in;
endmodule

// Module to compute determinant and trace
module det_trace_computation(
    input clk,
    input rst,
    input [15:0] Ix_blur,
    input [15:0] Iy_blur,
    input valid_in,
    output [31:0] det,
    output [31:0] trace,
    output valid_out
);
    reg [31:0] det_reg;
    reg [31:0] trace_reg;
    always @(posedge clk or negedge rst) begin
        // Step 3: Compute the determinant and trace of the matrix M
        if (!rst) begin
            det_reg <= 0;
            trace_reg <= 0;
        end else if (valid_in) begin
            // Compute determinant and trace using the blurred gradients
            det_reg <= Ix_blur * Iy_blur - (Ix_blur * Iy_blur);
            trace_reg <= Ix_blur + Iy_blur;
        end
    end
    assign det = det_reg;
    assign trace = trace_reg;
    assign valid_out = valid_in;
endmodule

// Module to compute Harris response
module corner_response(
    input clk,
    input rst,
    input [31:0] det,
    input [31:0] trace,
    input [7:0] k_param,
    input valid_in,
    output is_corner,
    output valid_out
);
    reg is_corner_reg;
    reg [31:0] R_reg;
    always @(posedge clk or negedge rst) begin
        // Step 4: Compute the Harris response R
        if (!rst) begin
            is_corner_reg <= 0;
            R_reg <= 0;
        end else if (valid_in) begin
            // Compute Harris response R using the determinant and trace values
            R_reg <= det - k_param * trace * trace;
            if (R_reg > 0) begin
                is_corner_reg <= 1;
            end else begin
                is_corner_reg <= 0;
            end
        end
    end
    assign is_corner = is_corner_reg;
    assign valid_out = valid_in;
endmodule

// Top-level module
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
    wire [15:0] Ix;
    wire [15:0] Iy;
    wire Ix_valid;
    wire [15:0] Ix_blur;
    wire [15:0] Iy_blur;
    wire Iy_valid;
    wire [31:0] det;
    wire [31:0] trace;
    wire det_valid;
    sobel_operator sobel(
        .clk(clk),
        .rst(rst),
        .pixel_in(pixel_in),
        .valid_in(valid_in),
        .Ix(Ix),
        .Iy(Iy),
        .valid_out(Ix_valid)
    );
    gaussian_blur blur(
        .clk(clk),
        .rst(rst),
        .Ix(Ix),
        .Iy(Iy),
        .valid_in(Ix_valid),
        .Ix_blur(Ix_blur),
        .Iy_blur(Iy_blur),
        .valid_out(Iy_valid)
    );
    det_trace_computation det_trace(
        .clk(clk),
        .rst(rst),
        .Ix_blur(Ix_blur),
        .Iy_blur(Iy_blur),
        .valid_in(Iy_valid),
        .det(det),
        .trace(trace),
        .valid_out(det_valid)
    );
    corner_response corner(
        .clk(clk),
        .rst(rst),
        .det(det),
        .trace(trace),
        .k_param(k_param),
        .valid_in(det_valid),
        .is_corner(is_corner),
        .valid_out(valid_out)
    );
endmodule