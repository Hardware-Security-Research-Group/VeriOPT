module floating_point_multiplier #(
    parameter WIDTH = 32,  // Total bit-width
    parameter EXP_WIDTH = 8,  // Exponent bit-width
    parameter MANT_WIDTH = 23  // Mantissa bit-width
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,  // Rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Parameter for exponent bias
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1;

    // Internal wires and registers
    wire [EXP_WIDTH-1:0] exp_a, exp_b;
    wire [MANT_WIDTH-1:0] mant_a, mant_b;
    wire sign_a, sign_b;
    reg [EXP_WIDTH:0] exp_sum;
    reg [2*MANT_WIDTH+2:0] mant_product;  // Adjusted for possible shifts
    reg [EXP_WIDTH:0] normalized_exp;
    reg [MANT_WIDTH:0] normalized_mant;
    reg [EXP_WIDTH-1:0] final_exp;
    reg [MANT_WIDTH-1:0] final_mant;
    reg overflow_flag, underflow_flag, invalid_flag;
    wire zero_a, zero_b, inf_a, inf_b, nan_a, nan_b;

    // Step 1: Input Parsing
    assign sign_a = a[WIDTH-1];
    assign sign_b = b[WIDTH-1];
    assign exp_a = a[WIDTH-2:WIDTH-1-EXP_WIDTH];
    assign exp_b = b[WIDTH-2:WIDTH-1-EXP_WIDTH];
    assign mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit leading 1
    assign mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit leading 1

    // Detect special cases
    assign zero_a = (exp_a == 0 && mant_a == 0);
    assign zero_b = (exp_b == 0 && mant_b == 0);
    assign inf_a = (exp_a == {EXP_WIDTH{1'b1}} && mant_a == 0);
    assign inf_b = (exp_b == {EXP_WIDTH{1'b1}} && mant_b == 0);
    assign nan_a = (exp_a == {EXP_WIDTH{1'b1}} && mant_a != 0);
    assign nan_b = (exp_b == {EXP_WIDTH{1'b1}} && mant_b != 0);

    // Step 2: Preliminary Checks and Special Cases
    always @* begin
        if (zero_a || zero_b) begin
            product = 0;
            exception_flags = 3'b000;
        end else if (nan_a || nan_b) begin
            product = {1'b0, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b1}}};  // NaN representation
            exception_flags = 3'b001;  // Invalid operation
        end else if (inf_a || inf_b) begin
            product = {sign_a ^ sign_b, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};  // Inf representation
            exception_flags = 3'b000;
        end else begin
            // Step 3: Exponent Addition
            exp_sum = exp_a + exp_b - BIAS;

            // Step 4: Significand Multiplication
            mant_product = mant_a * mant_b;

            // Step 5: Sign Calculation
            product[WIDTH-1] = sign_a ^ sign_b;

            // Step 6: Normalization
            if (mant_product[2*MANT_WIDTH+2]) begin
                normalized_mant = mant_product[2*MANT_WIDTH+1:MANT_WIDTH+1];
                normalized_exp = exp_sum + 1;
            end else begin
                normalized_mant = mant_product[2*MANT_WIDTH:MANT_WIDTH];
                normalized_exp = exp_sum;
            end

            // Step 7: Rounding
            case (rnd_mode)
                3'b000: // Round to nearest even
                    if (normalized_mant[0]) begin
                        {overflow_flag, normalized_mant} = normalized_mant + 1;
                        if (overflow_flag) normalized_exp = normalized_exp + 1;
                    end
                3'b001: // Round towards zero (truncation)
                    ;  // No change needed
                3'b010: // Round towards positive infinity
                    if (sign_a ^ sign_b == 0 && normalized_mant[0]) begin
                        {overflow_flag, normalized_mant} = normalized_mant + 1;
                        if (overflow_flag) normalized_exp = normalized_exp + 1;
                    end
                3'b011: // Round towards negative infinity
                    if (sign_a ^ sign_b == 1 && normalized_mant[0]) begin
                        {overflow_flag, normalized_mant} = normalized_mant + 1;
                        if (overflow_flag) normalized_exp = normalized_exp + 1;
                    end
                default: ; // Default case
            endcase

            // Step 8: Exception Handling
            overflow_flag = normalized_exp >= {1'b1, {EXP_WIDTH{1'b0}}};
            underflow_flag = normalized_exp == 0;
            invalid_flag = 0;

            // Step 9: Output Composition
            if (overflow_flag) begin
                product = {product[WIDTH-1], {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};  // Overflow to infinity
                exception_flags = 3'b010;
            end else if (underflow_flag) begin
                product = 0;  // Underflow to zero
                exception_flags = 3'b011;
            end else begin
                product[WIDTH-2:0] = {normalized_exp[EXP_WIDTH-1:0], normalized_mant[MANT_WIDTH-1:0]};
                exception_flags = 3'b000;
            end
        end
    end

endmodule