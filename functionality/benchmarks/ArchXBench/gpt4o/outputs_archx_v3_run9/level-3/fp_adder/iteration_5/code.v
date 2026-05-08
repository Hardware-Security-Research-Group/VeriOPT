module floating_point_adder #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Sign bit + Exponent + Mantissa
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Internal signals for sign, exponent, and mantissa
wire sign_a, sign_b;
wire [EXP_WIDTH-1:0] exp_a, exp_b;
wire [MANT_WIDTH:0] mant_a, mant_b; // Include hidden bit

// Extract sign, exponent, and mantissa
assign sign_a = a[WIDTH-1];
assign exp_a = a[WIDTH-2:MANT_WIDTH];
assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add hidden bit

assign sign_b = b[WIDTH-1];
assign exp_b = b[WIDTH-2:MANT_WIDTH];
assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add hidden bit

// Declare registers for intermediate calculations
reg [MANT_WIDTH+1:0] mant_sum; // Extra bit for carry
reg result_sign;
reg [MANT_WIDTH:0] normalized_mant;
reg [EXP_WIDTH-1:0] normalized_exp;
reg [MANT_WIDTH-1:0] rounded_mantissa;
reg [EXP_WIDTH-1:0] aligned_exp;
reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
reg [2:0] exceptions;
wire [EXP_WIDTH-1:0] exp_diff;

// Calculate exponent difference
assign exp_diff = (exp_a >= exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);

// Align the smaller exponent and mantissa
always @(*) begin
    if (exp_a >= exp_b) begin
        aligned_exp = exp_a;
        aligned_mant_a = mant_a;
        aligned_mant_b = mant_b >> exp_diff;
    end else begin
        aligned_exp = exp_b;
        aligned_mant_a = mant_a >> exp_diff;
        aligned_mant_b = mant_b;
    end
end

// Special case handling: NaN and Infinity
always @(*) begin
    exception_flags = 3'b000; // Default: no exceptions

    // Check for NaN
    if ((exp_a == {EXP_WIDTH{1'b1}} && mant_a[MANT_WIDTH-1:0] != 0) ||
        (exp_b == {EXP_WIDTH{1'b1}} && mant_b[MANT_WIDTH-1:0] != 0)) begin
        sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN
        exception_flags = 3'b100; // Invalid operation
    end
    // Check for Infinity
    else if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
        if (a == {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}} &&
            b == {sign_b, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}} && sign_a != sign_b) begin
            sum = {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // NaN
            exception_flags = 3'b100; // Invalid operation
        end else begin
            sum = {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
        end
    end
    // Check for Zero
    else if ((exp_a == 0 && mant_a[MANT_WIDTH-1:0] == 0) || (exp_b == 0 && mant_b[MANT_WIDTH-1:0] == 0)) begin
        // Handle +0 and -0 cases
        if (a[WIDTH-1:0] == b[WIDTH-1:0]) begin
            sum = a; // Both are zero, result is either +0 or -0 based on input
        end else if (rnd_mode == 3'b011) begin
            sum = {1'b1, {WIDTH-1{1'b0}}}; // Round toward negative infinity
        end else begin
            sum = {1'b0, {WIDTH-1{1'b0}}}; // Round toward zero or positive infinity
        end
    end else begin
        // Normal operation: Significand Addition
        if (sign_a == sign_b) begin
            mant_sum = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else begin
            if (aligned_mant_a >= aligned_mant_b) begin
                mant_sum = aligned_mant_a - aligned_mant_b;
                result_sign = sign_a;
            end else begin
                mant_sum = aligned_mant_b - aligned_mant_a;
                result_sign = sign_b;
            end
        end

        // Check for zero result after addition/subtraction
        if (mant_sum == 0) begin
            sum = {result_sign, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Zero result
        end else begin
            // Normalization
            if (mant_sum[MANT_WIDTH+1]) begin
                // If carry-out, shift right
                normalized_mant = mant_sum[MANT_WIDTH+1:1];
                normalized_exp = aligned_exp + 1;
            end else begin
                // Normalize left
                normalized_mant = mant_sum[MANT_WIDTH:0];
                normalized_exp = aligned_exp;
                while (normalized_mant[MANT_WIDTH] == 0 && normalized_exp > 0) begin
                    normalized_mant = normalized_mant << 1;
                    normalized_exp = normalized_exp - 1;
                end
            end

            // Rounding
            rounded_mantissa = normalized_mant[MANT_WIDTH-1:0];
            case (rnd_mode)
                3'b000: begin // round to nearest
                    if (normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
                end
                3'b001: begin // round toward zero (truncate)
                    // No additional action needed
                end
                3'b010: begin // round toward positive infinity
                    if (!result_sign && normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
                end
                3'b011: begin // round toward negative infinity
                    if (result_sign && normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
                end
                default: begin
                    if (normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
                end
            endcase

            // Exception Handling
            exceptions = 3'b000; // Reset exceptions
            if (normalized_exp >= {EXP_WIDTH{1'b1}}) begin
                exceptions[1] = 1; // Overflow
                sum = {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
            end else if (normalized_exp == 0) begin
                exceptions[0] = 1; // Underflow
                sum = {result_sign, normalized_exp, rounded_mantissa};
            end else begin
                sum = {result_sign, normalized_exp, rounded_mantissa};
            end
        end
    end
end

// Output Generation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        sum <= 0;
        exception_flags <= 0;
    end else begin
        exception_flags <= exceptions;
    end
end

endmodule