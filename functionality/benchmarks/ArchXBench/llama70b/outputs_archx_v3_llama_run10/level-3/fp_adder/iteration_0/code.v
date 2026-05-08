// Step 1: Define Parameters and Signals
module floating_point_adder(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [31:0] sum,
    output reg [2:0] exception_flags
);

// Define parameters for floating point format
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;

// Step 2: Separate Sign, Exponent, and Significand
reg sign_a, sign_b;
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH-1:0] mant_a, mant_b;

always @(*) begin
    // Separate sign, exponent, and significand from input floating point numbers
    sign_a = a[31];
    exp_a = a[30:23];
    mant_a = a[22:0];
    sign_b = b[31];
    exp_b = b[30:23];
    mant_b = b[22:0];
end

// Step 3: Exponent Alignment
reg [MANT_WIDTH-1:0] mant_b_aligned;
reg [EXP_WIDTH-1:0] diff;

always @(*) begin
    // Calculate difference in exponents
    diff = exp_a - exp_b;
    // Align exponents by shifting mantissa of b
    if (diff > 0) begin
        mant_b_aligned = mant_b >> diff;
    end else begin
        mant_b_aligned = mant_b << -diff;
    end
end

// Step 4: Significand Addition
reg [MANT_WIDTH-1:0] sum_mant;

always @(*) begin
    // Add aligned mantissas
    sum_mant = mant_a + mant_b_aligned;
end

// Step 5: Normalization
reg [MANT_WIDTH-1:0] sum_mant_normalized;
reg [EXP_WIDTH-1:0] shifts;

always @(*) begin
    // Normalize result by shifting mantissa to the left
    shifts = MANT_WIDTH - 1 - $clog2(sum_mant);
    sum_mant_normalized = sum_mant << shifts;
end

// Step 6: Rounding
reg [MANT_WIDTH-1:0] sum_mant_rounded;

always @(*) begin
    // Round normalized result according to specified rounding mode
    case (rnd_mode)
        3'b000: begin // Round to nearest
            sum_mant_rounded = sum_mant_normalized + (sum_mant_normalized[0] ? 1'b1 : 1'b0);
        end
        3'b001: begin // Round toward zero
            sum_mant_rounded = sum_mant_normalized;
        end
        3'b010: begin // Round toward infinity
            sum_mant_rounded = sum_mant_normalized + 1'b1;
        end
        3'b011: begin // Round toward negative infinity
            sum_mant_rounded = sum_mant_normalized - 1'b1;
        end
        default: begin
            sum_mant_rounded = sum_mant_normalized;
        end
    endcase
end

// Step 7: Exception Detection and Handling
always @(*) begin
    // Detect and handle exceptional events during computation
    if (exp_a == 0 && exp_b == 0) begin // Both operands are zero
        exception_flags = 3'b001;
    end else if (exp_a == 255 && exp_b == 255) begin // Both operands are infinity
        exception_flags = 3'b010;
    end else if (exp_a == 0 && exp_b == 255) begin // Operand a is zero and operand b is infinity
        exception_flags = 3'b011;
    end else if (exp_a == 255 && exp_b == 0) begin // Operand a is infinity and operand b is zero
        exception_flags = 3'b100;
    end else begin
        exception_flags = 3'b000;
    end
end

// Step 8: Combine Results
always @(*) begin
    // Combine results of addition, normalization, rounding, and exception detection
    sum = {sign_a, exp_a + shifts, sum_mant_rounded};
end

// Step 9: Implement Optional Rounding Mode Control
// Implemented in Step 6

// Step 10: Parameterize the Design
// Parameters defined in Step 1
endmodule