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

// Step 1: Exponent Alignment
// 1a. Extract sign, exponent, and mantissa
assign sign_a = a[WIDTH-1];
assign exp_a = a[WIDTH-2:MANT_WIDTH];
assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add hidden bit

assign sign_b = b[WIDTH-1];
assign exp_b = b[WIDTH-2:MANT_WIDTH];
assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add hidden bit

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
    else if (exp_a == 0 && mant_a[MANT_WIDTH-1:0] == 0) begin
        sum = b; // If a is zero, result is b
    end else if (exp_b == 0 && mant_b[MANT_WIDTH-1:0] == 0) begin
        sum = a; // If b is zero, result is a
    end
    else begin
        // Normal operation
        // 1b. Align exponents
        wire [EXP_WIDTH-1:0] exp_diff;
        wire [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
        wire [EXP_WIDTH-1:0] aligned_exp;

        // Calculate exponent difference
        assign exp_diff = (exp_a >= exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);

        // Align the smaller exponent
        assign aligned_exp = (exp_a >= exp_b) ? exp_a : exp_b;
        assign aligned_mant_a = (exp_a >= exp_b) ? mant_a : (mant_a >> exp_diff);
        assign aligned_mant_b = (exp_a >= exp_b) ? (mant_b >> exp_diff) : mant_b;

        // Step 2: Significand Addition
        reg [MANT_WIDTH+1:0] mant_sum; // Extra bit for carry
        reg result_sign; // Changed from wire to reg to allow procedural assignment

        // 2a. Add or subtract significands based on signs
        always @(*) begin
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
        end

        // Step 3: Normalization
        reg [MANT_WIDTH:0] normalized_mant;
        reg [EXP_WIDTH-1:0] normalized_exp;

        // 3a & 3b. Normalize result
        always @(*) begin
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
        end

        // Step 4: Rounding
        reg [MANT_WIDTH-1:0] rounded_mantissa;

        // 4a & 4b. Apply rounding based on rnd_mode
        always @(*) begin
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
                // Add more rounding modes as needed
                default: begin
                    // Default to round to nearest
                    if (normalized_mant[0] == 1) rounded_mantissa = rounded_mantissa + 1;
                end
            endcase
        end

        // Step 5: Exception Handling
        // 5b. Overflow/Underflow detection
        always @(*) begin
            if (normalized_exp >= {EXP_WIDTH{1'b1}}) begin
                exceptions[1] = 1; // Overflow
                sum = {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
            end else if (normalized_exp == 0) begin
                exceptions[0] = 1; // Underflow
                sum = {result_sign, normalized_exp, rounded_mantissa};
            end else begin
                exceptions[1:0] = 2'b00; // No overflow or underflow
                sum = {result_sign, normalized_exp, rounded_mantissa};
            end
        end
    end
end

// Step 6: Output Generation
// 6a & 6b. Assign outputs
always @(posedge clk or posedge rst) begin
    if (rst) begin
        sum <= 0;
        exception_flags <= 0;
    end else begin
        exception_flags <= exceptions;
    end
end

endmodule