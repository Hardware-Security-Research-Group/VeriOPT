module floating_point_multiplier #(parameter WIDTH = 32, parameter EXP_WIDTH = 8, parameter MANT_WIDTH = 23) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,  // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Constants for bias calculation
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1;

    // Step 1: Parsing Input Operands
    wire sign_a, sign_b;
    wire [EXP_WIDTH-1:0] exp_a, exp_b;
    wire [MANT_WIDTH:0] mant_a, mant_b; // Include implicit leading 1

    assign sign_a = a[WIDTH-1];
    assign sign_b = b[WIDTH-1];
    assign exp_a = a[WIDTH-2:MANT_WIDTH];
    assign exp_b = b[WIDTH-2:MANT_WIDTH];
    assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit leading 1
    assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit leading 1

    // Step 2: Handle Special Cases
    wire is_zero_a, is_zero_b, is_inf_a, is_inf_b, is_nan_a, is_nan_b;
    assign is_zero_a = (exp_a == 0) && (a[MANT_WIDTH-1:0] == 0);
    assign is_zero_b = (exp_b == 0) && (b[MANT_WIDTH-1:0] == 0);
    assign is_inf_a = (exp_a == {EXP_WIDTH{1'b1}}) && (a[MANT_WIDTH-1:0] == 0);
    assign is_inf_b = (exp_b == {EXP_WIDTH{1'b1}}) && (b[MANT_WIDTH-1:0] == 0);
    assign is_nan_a = (exp_a == {EXP_WIDTH{1'b1}}) && (a[MANT_WIDTH-1:0] != 0);
    assign is_nan_b = (exp_b == {EXP_WIDTH{1'b1}}) && (b[MANT_WIDTH-1:0] != 0);

    // Step 3: Exponent Calculation
    reg [EXP_WIDTH:0] exp_sum; // Extra bit for overflow
    reg [EXP_WIDTH-1:0] exp_result;
    always @* begin
        exp_sum = exp_a + exp_b;
        exp_result = exp_sum - BIAS;
    end

    // Step 4: Significand Multiplication
    reg [2*MANT_WIDTH+1:0] mant_product; // Double width for multiplication
    always @* begin
        mant_product = mant_a * mant_b;
    end

    // Step 5: Sign Calculation
    wire sign_result;
    assign sign_result = sign_a ^ sign_b;

    // Step 6: Normalization and Rounding
    reg [MANT_WIDTH-1:0] mant_result;
    always @* begin
        if (mant_product[2*MANT_WIDTH+1]) begin
            // Normalization shift right
            mant_result = mant_product[2*MANT_WIDTH:MANT_WIDTH+1];
            exp_result = exp_result + 1;
        end else begin
            mant_result = mant_product[2*MANT_WIDTH-1:MANT_WIDTH];
        end
        // Rounding logic based on rnd_mode could be added here
    end

    // Step 7: Exception Handling
    always @* begin
        exception_flags = 3'b000; // Default no exception
        if (is_nan_a || is_nan_b) begin
            product = {1'b0, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b1}}}; // NaN
            exception_flags[2] = 1; // Invalid operation
        end else if (is_inf_a || is_inf_b) begin
            product = {sign_result, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
        end else if (exp_result > {EXP_WIDTH{1'b1}}) begin
            product = {sign_result, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Overflow to Infinity
            exception_flags[1] = 1; // Overflow
        end else if (exp_result == 0) begin
            product = {sign_result, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Underflow to Zero
            exception_flags[0] = 1; // Underflow
        end else if (is_zero_a || is_zero_b) begin
            product = {sign_result, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Zero
        end else begin
            product = {sign_result, exp_result, mant_result}; // Normal product
        end
    end

endmodule