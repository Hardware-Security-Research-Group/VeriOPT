module fp_mult_pipeline #(parameter LATENCY = 5) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Constants
    parameter EXP_WIDTH = 8;
    parameter MANT_WIDTH = 23;
    parameter TOTAL_WIDTH = 32;
    parameter BIAS = (1 << (EXP_WIDTH - 1)) - 1;
    parameter MAX_EXP = (1 << EXP_WIDTH) - 1;
    parameter MIN_EXP = 1;
    parameter MSB = TOTAL_WIDTH - 1;
    parameter CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {(MANT_WIDTH-1){1'b0}}};
    parameter ZERO_EXP_MANT = {(EXP_WIDTH + MANT_WIDTH){1'b0}};

    // Stage 1: Input Unpacking
    wire sign_a = a[MSB];
    wire sign_b = b[MSB];
    wire [EXP_WIDTH-1:0] exp_a = a[30:23];
    wire [EXP_WIDTH-1:0] exp_b = b[30:23];
    wire [MANT_WIDTH:0] mant_a = (exp_a == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]};
    wire [MANT_WIDTH:0] mant_b = (exp_b == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]};
    wire is_nan_a = (exp_a == MAX_EXP) && (a[22:0] != 0);
    wire is_nan_b = (exp_b == MAX_EXP) && (b[22:0] != 0);
    wire is_inf_a = (exp_a == MAX_EXP) && (a[22:0] == 0);
    wire is_inf_b = (exp_b == MAX_EXP) && (b[22:0] == 0);
    wire is_zero_a = (exp_a == 0) && (a[22:0] == 0);
    wire is_zero_b = (exp_b == 0) && (b[22:0] == 0);
    wire sign_result = sign_a ^ sign_b;

    // Stage 2: Exponent Calculation
    wire [EXP_WIDTH:0] exp_sum = exp_a + exp_b - BIAS;

    // Stage 3: Mantissa Multiplication
    wire [2*MANT_WIDTH+1:0] mant_product = mant_a * mant_b;

    // Stage 4: Normalization
    reg [MANT_WIDTH:0] mantissa_norm;
    reg [EXP_WIDTH:0] exp_norm;
    
    always @(*) begin
        if (mant_product[2*MANT_WIDTH+1]) begin
            mantissa_norm = mant_product[2*MANT_WIDTH:2*MANT_WIDTH-MANT_WIDTH];
            exp_norm = exp_sum + 1;
        end else begin
            mantissa_norm = mant_product[2*MANT_WIDTH-1:2*MANT_WIDTH-MANT_WIDTH-1];
            exp_norm = exp_sum;
        end
    end

    // Stage 5: Special Cases Handling and Rounding
    reg [31:0] packed_result;
    always @(*) begin
        // Special case handling
        if (is_nan_a || is_nan_b || (is_inf_a && is_zero_b) || (is_inf_b && is_zero_a)) begin
            packed_result = CANONICAL_NAN;
        end else if (is_inf_a || is_inf_b) begin
            packed_result = {sign_result, MAX_EXP, {(MANT_WIDTH){1'b0}}};
        end else if (is_zero_a || is_zero_b) begin
            packed_result = {sign_result, ZERO_EXP_MANT};
        end else if (exp_norm >= MAX_EXP) begin
            packed_result = {sign_result, MAX_EXP, {(MANT_WIDTH){1'b0}}}; // Overflow to infinity
        end else if (exp_norm < MIN_EXP) begin
            packed_result = {sign_result, ZERO_EXP_MANT}; // Underflow to zero
        end else begin
            // Rounding logic to apply round-to-nearest-even
            reg [MANT_WIDTH:0] mantissa_rounded;
            reg round_bit, sticky_bit;
            round_bit = mant_product[2*MANT_WIDTH-MANT_WIDTH-1];
            sticky_bit = |mant_product[2*MANT_WIDTH-MANT_WIDTH-2:0];
            if (round_bit && (sticky_bit || mantissa_norm[0])) begin
                mantissa_rounded = mantissa_norm + 1;
                if (mantissa_rounded[MANT_WIDTH]) begin
                    mantissa_rounded = mantissa_rounded >> 1;
                    exp_norm = exp_norm + 1;
                end
            end else begin
                mantissa_rounded = mantissa_norm;
            end
            packed_result = {sign_result, exp_norm[EXP_WIDTH-1:0], mantissa_rounded[MANT_WIDTH-1:0]};
        end
    end

    // Pipeline Registers
    reg [LATENCY-1:0] valid_pipeline;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
            valid_out <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[LATENCY-2:0], valid_in};
            valid_out <= valid_pipeline[LATENCY-1];
        end
    end

    // Final Output
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
        end else if (valid_pipeline[LATENCY-1]) begin
            result <= packed_result;
        end
    end

endmodule