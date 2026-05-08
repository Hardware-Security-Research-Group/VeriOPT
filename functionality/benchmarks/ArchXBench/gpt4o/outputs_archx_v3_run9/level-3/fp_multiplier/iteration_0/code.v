// Floating Point Multiplier Module
module floating_point_multiplier #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Total width: sign + exponent + mantissa
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Internal parameters
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1; // Bias for exponent

    // Internal registers
    reg [EXP_WIDTH-1:0] exp_a, exp_b, exp_result;
    reg [MANT_WIDTH:0] mant_a, mant_b; // Include hidden bit
    reg sign_a, sign_b, sign_result;
    reg [2*MANT_WIDTH+1:0] mant_product; // Product of two mantissas
    reg [EXP_WIDTH-1:0] normalized_exp;
    reg [MANT_WIDTH:0] normalized_mant;
    reg [WIDTH-1:0] rounded_result;

    // Step 1: Input Decomposition
    always @(*) begin
        sign_a = a[WIDTH-1];
        sign_b = b[WIDTH-1];
        exp_a = a[WIDTH-2:MANT_WIDTH];
        exp_b = b[WIDTH-2:MANT_WIDTH];
        mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Adding implicit leading 1
        mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Adding implicit leading 1
    end

    // Step 2: Sign Calculation
    always @(*) begin
        sign_result = sign_a ^ sign_b;
    end

    // Step 3: Exponent Addition
    always @(*) begin
        exp_result = exp_a + exp_b - BIAS;
    end

    // Step 4: Mantissa Multiplication
    always @(*) begin
        mant_product = mant_a * mant_b;
    end

    // Step 5: Normalization
    always @(*) begin
        if (mant_product[2*MANT_WIDTH+1]) begin
            normalized_mant = mant_product[2*MANT_WIDTH:MANT_WIDTH];
            normalized_exp = exp_result + 1;
        end else begin
            normalized_mant = mant_product[2*MANT_WIDTH-1:MANT_WIDTH-1];
            normalized_exp = exp_result;
        end
    end

    // Step 6: Rounding
    always @(*) begin
        case (rnd_mode)
            3'b000: // Round to nearest (even)
                rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]};
            3'b001: // Round towards zero
                rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]};
            3'b010: // Round up (towards +∞)
                if (normalized_mant[0]) // Check least significant bit for rounding
                    rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]} + 1;
                else
                    rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]};
            3'b011: // Round down (towards -∞)
                if (normalized_mant[0]) // Check least significant bit for rounding
                    rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]} - 1;
                else
                    rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]};
            default: // Default to round to nearest
                rounded_result = {sign_result, normalized_exp, normalized_mant[MANT_WIDTH-1:0]};
        endcase
    end

    // Step 7: Exception Handling
    always @(*) begin
        exception_flags = 3'b000;
        if (normalized_exp >= ((1 << EXP_WIDTH) - 1)) begin
            exception_flags[0] = 1; // Overflow
            rounded_result = {sign_result, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Set to infinity
        end else if (normalized_exp == 0 && mant_product == 0) begin
            exception_flags[1] = 1; // Underflow/Zero
            rounded_result = {sign_result, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}}; // Set to zero
        end
        // Add more exception logic as needed for NaNs and other cases.
    end

    // Step 8: Special Case Handling
    always @(*) begin
        if (exp_a == {EXP_WIDTH{1'b1}}) begin
            if (mant_a != 0) begin
                rounded_result = {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN
                exception_flags[2] = 1; // Set invalid flag
            end else begin
                rounded_result = {sign_result, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
            end
        end
        if (exp_b == {EXP_WIDTH{1'b1}}) begin
            if (mant_b != 0) begin
                rounded_result = {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN
                exception_flags[2] = 1; // Set invalid flag
            end else begin
                rounded_result = {sign_result, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
            end
        end
    end

    // Step 9: Output Construction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
        end else begin
            product <= rounded_result;
        end
    end

    // Step 10: Parameterization
    // Already included via parameter definitions

    // Step 11: Pipeline Staging (optional)
    // Not implemented here, can be added based on performance needs

endmodule