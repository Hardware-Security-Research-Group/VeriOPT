// Floating Point Adder Module

module floating_point_adder #(
    parameter EXP_WIDTH = 8,   // Exponent width
    parameter MANT_WIDTH = 23, // Mantissa width
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Total width for IEEE 754
)(
    input clk,                 // Clock signal
    input rst,                 // Reset signal
    input [WIDTH-1:0] a,       // First floating point operand
    input [WIDTH-1:0] b,       // Second floating point operand
    input [2:0] rnd_mode,      // Rounding mode (optional)
    output reg [WIDTH-1:0] sum,// Computed floating point result
    output reg [2:0] exception_flags // Exception flags
);

    // Step 1: Input Parsing and Initialization
    // 1a. Parse input operands `a` and `b`
    wire sign_a, sign_b; 
    wire [EXP_WIDTH-1:0] exp_a, exp_b;
    wire [MANT_WIDTH:0] mant_a, mant_b; // Including implicit leading 1

    assign sign_a = a[WIDTH-1];
    assign exp_a = a[WIDTH-2:WIDTH-1-EXP_WIDTH];
    assign mant_a = {1'b1, a[MANT_WIDTH-2:0]}; // Implicit leading 1

    assign sign_b = b[WIDTH-1];
    assign exp_b = b[WIDTH-2:WIDTH-1-EXP_WIDTH];
    assign mant_b = {1'b1, b[MANT_WIDTH-2:0]}; // Implicit leading 1

    reg [EXP_WIDTH-1:0] exp_result;
    reg [MANT_WIDTH:0] mant_result;
    reg sign_result;

    // Step 2: Handling Special Cases
    always @(*) begin
        // 2a. Check for special cases (zero, infinity, NaN)
        if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0) || (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0)) begin
            // NaN detected
            sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b1}}};
            exception_flags = 3'b001; // Invalid operation
        end else if ((exp_a == {EXP_WIDTH{1'b1}}) || (exp_b == {EXP_WIDTH{1'b1}})) begin
            // Infinity detected
            sum = {sign_a ^ sign_b, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};
            exception_flags = 3'b000; // No exception
        end else if ((exp_a == 0 && mant_a == 0) && (exp_b == 0 && mant_b == 0)) begin
            // Both operands are zero
            sum = {1'b0, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
            exception_flags = 3'b000; // No exception
        end else begin
            // Proceed with normal operation
            exception_flags = 3'b000; // Clear exception flags initially

            // Step 3: Exponent Alignment
            // 3a. Compare exponents and align significands
            if (exp_a > exp_b) begin
                exp_result = exp_a;
                mant_result = mant_a + (mant_b >> (exp_a - exp_b));
                sign_result = sign_a;
            end else if (exp_b > exp_a) begin
                exp_result = exp_b;
                mant_result = mant_b + (mant_a >> (exp_b - exp_a));
                sign_result = sign_b;
            end else begin
                exp_result = exp_a;
                mant_result = mant_a + mant_b;
                sign_result = sign_a; // Arbitrary choice for same exponent
            end

            // Step 4: Significand Addition
            // 4a. Add or subtract significands based on operand signs
            if (sign_a != sign_b) begin
                mant_result = (mant_a > mant_b) ? (mant_a - mant_b) : (mant_b - mant_a);
                sign_result = (mant_a > mant_b) ? sign_a : sign_b;
            end

            // Step 5: Normalization
            // 5a. Normalize the result
            if (mant_result[MANT_WIDTH+1]) begin // Overflow in addition
                mant_result = mant_result >> 1;
                exp_result = exp_result + 1;
            end else begin
                while (!mant_result[MANT_WIDTH] && exp_result > 0) begin
                    mant_result = mant_result << 1;
                    exp_result = exp_result - 1;
                end
            end

            // Step 6: Rounding
            // 6a. Implement rounding logic
            case (rnd_mode)
                3'b000: ; // Round to nearest (default, no operation needed)
                3'b001: begin // Round toward zero
                    // Truncate the excess bits
                    mant_result = mant_result; // No change for truncation
                end
                3'b010: begin // Round toward positive infinity
                    if (mant_result[MANT_WIDTH-1:0] != 0) begin
                        mant_result = mant_result + 1;
                    end
                end
                3'b011: begin // Round toward negative infinity
                    // Rounding logic depends on the sign
                    if (mant_result[MANT_WIDTH-1:0] != 0 && sign_result) begin
                        mant_result = mant_result + 1;
                    end
                end
                default: ; // Implement other rounding modes as necessary
            endcase

            // Step 7: Exception Handling
            // 7a. Detect overflow, underflow
            if (exp_result == {EXP_WIDTH{1'b1}}) begin
                exception_flags = 3'b010; // Overflow
            end else if (exp_result == 0) begin
                exception_flags = 3'b100; // Underflow
            end

            // Step 8: Output Assignment
            // 8a. Combine components into final result
            sum = {sign_result, exp_result, mant_result[MANT_WIDTH-1:0]};
        end
    end

endmodule