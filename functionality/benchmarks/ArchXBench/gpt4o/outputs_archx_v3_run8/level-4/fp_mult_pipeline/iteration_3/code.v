// Define the pipelined floating-point multiplier module
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Parameters and constants for IEEE-754 single-precision
    localparam EXP_WIDTH = 8;
    localparam MANT_WIDTH = 23;
    localparam TOTAL_WIDTH = 32;
    localparam BIAS = 127; // 2^(EXP_WIDTH-1) - 1
    localparam MAX_EXP = 255; // 2^EXP_WIDTH - 1
    localparam MIN_EXP = 1;
    localparam MSB = TOTAL_WIDTH - 1;
    localparam CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH{1'b0}}};
    localparam ZERO_EXP_MANT = {TOTAL_WIDTH{1'b0}};

    // Internal registers for pipeline stages
    reg [31:0] a_reg [0:LATENCY-1];
    reg [31:0] b_reg [0:LATENCY-1];
    reg valid_reg [0:LATENCY-1];

    // Stage 1: Input Unpacking
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH-1:0] frac_a, frac_b;
    reg [MANT_WIDTH:0] mant_a, mant_b;

    // Stage 2: Exponent Calculation and Mantissa Multiplication
    reg [EXP_WIDTH:0] adj_exp;
    reg [47:0] mant_prod;

    // Stage 3: Normalization
    reg [EXP_WIDTH:0] exp;
    reg [MANT_WIDTH:0] mantissa;

    // Stage 4: Special Cases, Rounding, and Packing
    reg [31:0] packed_result;
    reg rounding_bit, sticky_bit;

    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all pipeline registers
            for (i = 0; i < LATENCY; i = i + 1) begin
                a_reg[i] <= 0;
                b_reg[i] <= 0;
                valid_reg[i] <= 0;
            end
        end else begin
            // Shift pipeline registers
            for (i = LATENCY - 1; i > 0; i = i - 1) begin
                a_reg[i] <= a_reg[i-1];
                b_reg[i] <= b_reg[i-1];
                valid_reg[i] <= valid_reg[i-1];
            end
            // Capture inputs in the first stage
            a_reg[0] <= a;
            b_reg[0] <= b;
            valid_reg[0] <= valid_in;
        end
    end

    // Stage 1: Input Unpacking
    always @(*) begin
        // Extract sign, exponent, and fraction
        sign_a = a_reg[0][31];
        sign_b = b_reg[0][31];
        exp_a = a_reg[0][30:23];
        exp_b = b_reg[0][30:23];
        frac_a = a_reg[0][22:0];
        frac_b = b_reg[0][22:0];

        // Normalize inputs
        mant_a = (exp_a == 0) ? {1'b0, frac_a} : {1'b1, frac_a};
        mant_b = (exp_b == 0) ? {1'b0, frac_b} : {1'b1, frac_b};
    end

    // Stage 2: Exponent Calculation and Mantissa Multiplication
    always @(*) begin
        // Calculate adjusted exponent
        adj_exp = exp_a + exp_b - BIAS;

        // Multiply mantissas
        mant_prod = mant_a * mant_b;
    end

    // Stage 3: Normalization
    always @(*) begin
        // Normalize the product
        if (mant_prod[47] == 1) begin
            mantissa = mant_prod[47:24];
            exp = adj_exp + 1;
            rounding_bit = mant_prod[23];
            sticky_bit = |mant_prod[22:0];
        end else begin
            mantissa = mant_prod[46:23];
            exp = adj_exp;
            rounding_bit = mant_prod[22];
            sticky_bit = |mant_prod[21:0];
        end
    end

    // Stage 4: Rounding, Special Cases, and Packing
    always @(*) begin
        // Round to nearest even
        if (rounding_bit && (sticky_bit || mantissa[0])) begin
            mantissa = mantissa + 1;
            if (mantissa == (1 << MANT_WIDTH)) begin
                mantissa = mantissa >> 1;
                exp = exp + 1;
            end
        end

        // Handle special cases with priority order
        if ((exp_a == MAX_EXP && frac_a != 0) || (exp_b == MAX_EXP && frac_b != 0)) begin
            // NaN handling: If any operand is NaN, result is NaN
            packed_result = CANONICAL_NAN;
        end else if (exp_a == 0 && frac_a == 0 && exp_b == MAX_EXP) begin
            // Handle NaN for 0 * Inf
            packed_result = CANONICAL_NAN;
        end else if (exp_b == 0 && frac_b == 0 && exp_a == MAX_EXP) begin
            // Handle NaN for Inf * 0
            packed_result = CANONICAL_NAN;
        end else if (exp_a == 0 && exp_b == 0) begin
            // Handle signed zero
            packed_result = {sign_a ^ sign_b, ZERO_EXP_MANT};
        end else if ((exp_a == MAX_EXP && frac_a == 0) || (exp_b == MAX_EXP && frac_b == 0)) begin
            // Handle infinity
            packed_result = {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}};
        end else if (exp >= MAX_EXP) begin
            // Overflow results in infinity
            packed_result = {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}};
        end else if (exp < MIN_EXP) begin
            // Underflow results in zero
            packed_result = {sign_a ^ sign_b, ZERO_EXP_MANT};
        end else begin
            // Normal result
            packed_result = {sign_a ^ sign_b, exp[EXP_WIDTH-1:0], mantissa[MANT_WIDTH-1:0]};
        end
    end

    // Output the final result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else begin
            result <= packed_result;
            valid_out <= valid_reg[LATENCY-1];
        end
    end

endmodule