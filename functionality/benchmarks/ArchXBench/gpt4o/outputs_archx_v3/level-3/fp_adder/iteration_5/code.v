module floating_point_adder #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // 1 sign bit + exponent + mantissa
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a, // Operand A
    input [WIDTH-1:0] b, // Operand B
    input [2:0] rnd_mode, // Rounding mode
    output reg [WIDTH-1:0] sum, // Result
    output reg [2:0] exception_flags // Exception flags
);

    // Internal registers and wires
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exponent_a, exponent_b, diff_exponent;
    reg [MANT_WIDTH:0] mantissa_a, mantissa_b, shifted_mantissa;
    reg [EXP_WIDTH:0] sum_exponent; // One extra bit for overflow handling
    reg [MANT_WIDTH+2:0] sum_mantissa; // Extra bits for precision and rounding
    reg result_sign;
    
    // Special handling regs
    reg a_is_zero, b_is_zero, a_is_inf, b_is_inf, a_is_nan, b_is_nan;
    
    // Step 1: Input Separation and Special Case Detection
    always @* begin
        sign_a = a[WIDTH-1];
        sign_b = b[WIDTH-1];
        exponent_a = a[WIDTH-2:MANT_WIDTH];
        exponent_b = b[WIDTH-2:MANT_WIDTH];
        mantissa_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit 1 for normalized numbers
        mantissa_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit 1 for normalized numbers

        // Special cases detection
        a_is_zero = (exponent_a == 0) && (a[MANT_WIDTH-1:0] == 0);
        b_is_zero = (exponent_b == 0) && (b[MANT_WIDTH-1:0] == 0);
        a_is_inf = (exponent_a == {EXP_WIDTH{1'b1}}) && (a[MANT_WIDTH-1:0] == 0);
        b_is_inf = (exponent_b == {EXP_WIDTH{1'b1}}) && (b[MANT_WIDTH-1:0] == 0);
        a_is_nan = (exponent_a == {EXP_WIDTH{1'b1}}) && (a[MANT_WIDTH-1:0] != 0);
        b_is_nan = (exponent_b == {EXP_WIDTH{1'b1}}) && (b[MANT_WIDTH-1:0] != 0);
    end

    // Step 2: Special Case Handling
    always @* begin
        if (a_is_nan || b_is_nan) begin
            // Either operand is NaN
            sum = {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN representation
            exception_flags = 3'b100; // Invalid operation
        end else if (a_is_inf || b_is_inf) begin
            if (a_is_inf && b_is_inf && sign_a != sign_b) begin
                // Infinity - Infinity = NaN
                sum = {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN representation
                exception_flags = 3'b100; // Invalid operation
            end else begin
                // One operand is infinity
                sum = (a_is_inf) ? a : b; // Return the infinity operand
                exception_flags = 3'b000;
            end
        end else if (a_is_zero && b_is_zero) begin
            // Both operands are zero
            sum = (sign_a && sign_b) ? b : a; // Return correct signed zero
            exception_flags = 3'b000;
        end else begin
            // Step 3: Exponent Alignment
            if (exponent_a > exponent_b) begin
                diff_exponent = exponent_a - exponent_b;
                shifted_mantissa = mantissa_b >> diff_exponent;
                sum_exponent = exponent_a;
            end else begin
                diff_exponent = exponent_b - exponent_a;
                shifted_mantissa = mantissa_a >> diff_exponent;
                sum_exponent = exponent_b;
            end

            // Step 4: Significand Addition
            if (sign_a == sign_b) begin
                sum_mantissa = mantissa_a + shifted_mantissa;
                result_sign = sign_a;
            end else if (mantissa_a > shifted_mantissa) begin
                sum_mantissa = mantissa_a - shifted_mantissa;
                result_sign = sign_a;
            end else begin
                sum_mantissa = shifted_mantissa - mantissa_a;
                result_sign = sign_b;
            end

            // Step 5: Normalization
            if (sum_mantissa[MANT_WIDTH+1]) begin
                // Shift right if there's a carry
                sum_mantissa = sum_mantissa >> 1;
                sum_exponent = sum_exponent + 1;
            end else begin
                // Normalize
                while (!sum_mantissa[MANT_WIDTH] && sum_exponent > 0) begin
                    sum_mantissa = sum_mantissa << 1;
                    sum_exponent = sum_exponent - 1;
                end
            end

            // Step 6: Rounding
            case (rnd_mode)
                3'b000: begin // Round to nearest (default)
                    if (sum_mantissa[0]) begin
                        sum_mantissa = sum_mantissa + 1;
                    end
                end
                3'b001: begin // Round toward zero
                    // No additional rounding required
                end
                3'b010: begin // Round toward positive infinity
                    if (!result_sign && sum_mantissa[0]) begin
                        sum_mantissa = sum_mantissa + 1;
                    end
                end
                3'b011: begin // Round toward negative infinity
                    if (result_sign && sum_mantissa[0]) begin
                        sum_mantissa = sum_mantissa + 1;
                    end
                end
                // Additional rounding modes can be implemented here
            endcase

            // Step 7: Exception Handling
            exception_flags = 3'b000; // No exceptions by default
            if (sum_exponent >= {1'b0, {EXP_WIDTH{1'b1}}}) begin
                exception_flags[0] = 1; // Overflow
            end
            if (sum_exponent == 0 && sum_mantissa != 0) begin
                exception_flags[1] = 1; // Underflow
            end

            // Step 8: Output Construction
            sum = {result_sign, sum_exponent[EXP_WIDTH-1:0], sum_mantissa[MANT_WIDTH:1]};
        end
    end

    // Register updates
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            exception_flags <= 0;
        end else begin
            sum <= sum;
            exception_flags <= exception_flags;
        end
    end

endmodule