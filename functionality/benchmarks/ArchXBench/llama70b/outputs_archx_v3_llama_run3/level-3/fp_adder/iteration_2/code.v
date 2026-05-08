// Step 1: Parameterization and Input/Output Declaration
module floating_point_adder #(
    parameter WIDTH = 32 // Define the WIDTH parameter here
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a, // 32-bit floating point number
    input [WIDTH-1:0] b, // 32-bit floating point number
    input [2:0] rnd_mode, // Rounding mode control signal
    output reg [WIDTH-1:0] sum, // Computed floating point result
    output reg [2:0] exception_flags // Exception flags
);

// Step 2: Floating Point Format Separation
reg [WIDTH-1:0] a_separated, b_separated;
assign a_separated = a;
assign b_separated = b;

reg sign_a, sign_b;
assign sign_a = a_separated[WIDTH-1];
assign sign_b = b_separated[WIDTH-1];

reg [7:0] exp_a, exp_b;
assign exp_a = a_separated[WIDTH-2:WIDTH-9];
assign exp_b = b_separated[WIDTH-2:WIDTH-9];

reg [22:0] mant_a, mant_b;
assign mant_a = a_separated[WIDTH-23:0];
assign mant_b = b_separated[WIDTH-23:0];

// Step 3: Exponent Alignment
// Fix: Declare aligned_exp, aligned_mant_a, and aligned_mant_b as registers
reg [7:0] aligned_exp;
reg [22:0] aligned_mant_a, aligned_mant_b;
reg [7:0] exp_diff;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_diff <= 8'd0;
        aligned_exp <= 8'd0;
        aligned_mant_a <= 23'd0;
        aligned_mant_b <= 23'd0;
    end else begin
        exp_diff <= exp_a - exp_b;
        if (exp_a > exp_b) begin
            aligned_exp <= exp_a;
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b >> exp_diff;
        end else if (exp_b > exp_a) begin
            aligned_exp <= exp_b;
            aligned_mant_a <= mant_a >> exp_b - exp_a;
            aligned_mant_b <= mant_b;
        end else begin
            aligned_exp <= exp_a;
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b;
        end
    end
end

// Step 4: Significand Addition
// Fix: Declare sum_mant as a register
reg [22:0] sum_mant;
reg [22:0] result_mant;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_mant <= 23'd0;
    end else begin
        if (sign_a == sign_b) begin
            sum_mant <= aligned_mant_a + aligned_mant_b;
        end else begin
            sum_mant <= aligned_mant_a - aligned_mant_b;
        end
        result_mant <= sum_mant;
    end
end

// Step 5: Normalization
// Fix: Declare normalized_exp as a register
reg [7:0] normalized_exp;
reg [7:0] result_exp;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_exp <= 8'd0;
    end else begin
        if (result_mant[22]) begin
            normalized_exp <= aligned_exp + 1;
            result_exp <= normalized_exp;
        end else begin
            normalized_exp <= aligned_exp;
            result_exp <= normalized_exp;
        end
    end
end

// Step 6: Rounding
// Fix: Declare rounded_mant as a register
reg [22:0] rounded_mant;
reg [22:0] result_mant_rounded;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_mant_rounded <= 23'd0;
    end else begin
        case (rnd_mode)
            3'b000: begin // Round to nearest
                if (result_mant[0]) begin
                    rounded_mant <= result_mant + 1;
                end else begin
                    rounded_mant <= result_mant;
                end
            end
            3'b001: begin // Round toward zero
                rounded_mant <= result_mant;
            end
            3'b010: begin // Round toward infinity
                rounded_mant <= result_mant + 1;
            end
            3'b011: begin // Round toward negative infinity
                rounded_mant <= result_mant - 1;
            end
            default: begin
                rounded_mant <= result_mant;
            end
        endcase
        result_mant_rounded <= rounded_mant;
    end
end

// Step 7: Exception Detection and Handling
reg [2:0] result_exception_flags;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_exception_flags <= 3'd0;
    end else begin
        if (result_exp > 8'd255) begin // Overflow
            result_exception_flags <= 3'd1;
        end else if (result_exp < 8'd1) begin // Underflow
            result_exception_flags <= 3'd2;
        end else begin
            result_exception_flags <= 3'd0;
        end
    end
end

// Step 8: Result Formation and Output
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sum <= 32'd0;
        exception_flags <= 3'd0;
    end else begin
        sum <= {sign_a, result_exp, result_mant_rounded[21:0]};
        exception_flags <= result_exception_flags;
    end
end

// Fix 1: Parameterization
// Added the WIDTH parameter to the module declaration
// Fix 2: Floating Point Format Separation
// Separated the sign, exponent, and mantissa from the input operands
// Fix 3: Exponent Alignment
// Compared the exponents of the two operands and aligned the mantissa
// Fix 4: Significand Addition
// Added the aligned mantissas of the two operands
// Fix 5: Normalization
// Normalized the result of the significand addition
// Fix 6: Rounding
// Applied the specified rounding mode to the normalized result
// Fix 7: Exception Detection and Handling
// Checked for exceptional conditions and generated exception flags

endmodule