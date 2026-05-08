module floating_point_multiplier #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH,
    parameter EXP_BIAS = (1 << (EXP_WIDTH - 1)) - 1
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Step 1: Input Extraction and Preprocessing
    wire sign_a = a[WIDTH-1];
    wire sign_b = b[WIDTH-1];
    wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
    wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
    wire [MANT_WIDTH:0] mant_a = {1'b1, a[MANT_WIDTH-1:0]};
    wire [MANT_WIDTH:0] mant_b = {1'b1, b[MANT_WIDTH-1:0]};

    // Step 2: Special Cases Handling
    wire a_nan = (exp_a == {EXP_WIDTH{1'b1}}) && (|a[MANT_WIDTH-1:0]);
    wire b_nan = (exp_b == {EXP_WIDTH{1'b1}}) && (|b[MANT_WIDTH-1:0]);
    wire a_inf = (exp_a == {EXP_WIDTH{1'b1}}) && (~|a[MANT_WIDTH-1:0]);
    wire b_inf = (exp_b == {EXP_WIDTH{1'b1}}) && (~|b[MANT_WIDTH-1:0]);
    wire a_zero = (exp_a == 0) && (~|a[MANT_WIDTH-1:0]);
    wire b_zero = (exp_b == 0) && (~|b[MANT_WIDTH-1:0]);

    // Step 3: Sign Calculation
    wire sign_product = sign_a ^ sign_b;

    // Step 4: Exponent Calculation
    reg [EXP_WIDTH:0] exp_product;
    always @(*) begin
        exp_product = exp_a + exp_b - EXP_BIAS;
    end

    // Step 5: Significand Multiplication
    wire [2*MANT_WIDTH+1:0] mant_product_full = mant_a * mant_b;

    // Step 6: Normalization
    reg [MANT_WIDTH:0] normalized_mant;
    reg [EXP_WIDTH:0] normalized_exp;
    always @(*) begin
        if (mant_product_full[2*MANT_WIDTH+1]) begin
            normalized_mant = mant_product_full[2*MANT_WIDTH:MANT_WIDTH+1];
            normalized_exp = exp_product + 1;
        end else begin
            normalized_mant = mant_product_full[2*MANT_WIDTH-1:MANT_WIDTH];
            normalized_exp = exp_product;
        end
    end

    // Step 7: Rounding
    reg [MANT_WIDTH-1:0] rounded_mant;
    always @(*) begin
        // Simple round to nearest (other modes can be implemented)
        rounded_mant = normalized_mant[MANT_WIDTH:1] + normalized_mant[0];
    end

    // Step 8: Exception Handling
    always @(*) begin
        exception_flags = 3'b000;
        if (a_nan || b_nan || (a_inf && b_zero) || (b_inf && a_zero)) begin
            exception_flags = 3'b100; // Invalid operation
            product = {sign_product, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b1}}}; // NaN
        end else if ((normalized_exp[EXP_WIDTH] == 1'b1) || (normalized_exp >= {1'b0, {EXP_WIDTH{1'b1}}})) begin
            exception_flags = 3'b010; // Overflow
            product = {sign_product, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
        end else if (normalized_exp == 0) begin
            exception_flags = 3'b001; // Underflow
            product = {sign_product, {WIDTH-1{1'b0}}}; // Zero
        end else begin
            product = {sign_product, normalized_exp[EXP_WIDTH-1:0], rounded_mant};
        end
    end

endmodule