`timescale 1ns/1ns

// Constants for IEEE-754 single-precision format
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter TOTAL_WIDTH = 32;
parameter BIAS = 127;
parameter MAX_EXP = 255;
parameter MIN_EXP = 1;

// Canonical NaN and Zero constants
parameter CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH{1'b0}}};
parameter ZERO_EXP_MANT = {TOTAL_WIDTH-1{1'b0}};

// Main module for pipelined floating-point multiplier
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

    // Pipeline valid signal registers
    reg [LATENCY-1:0] valid_pipeline;

    // Stage 1: Input Unpacking
    reg [MANT_WIDTH:0] mant_a, mant_b;
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg sign_a, sign_b, zero_a, zero_b, inf_a, inf_b, nan_a, nan_b;

    always @(*) begin
        // Unpack sign, exponent, and mantissa
        sign_a = a[31];
        exp_a = a[30:23];
        mant_a = (exp_a == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]}; // Handle subnormal

        sign_b = b[31];
        exp_b = b[30:23];
        mant_b = (exp_b == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]}; // Handle subnormal

        // Detect special cases
        zero_a = (exp_a == 0 && a[22:0] == 0);
        zero_b = (exp_b == 0 && b[22:0] == 0);
        inf_a = (exp_a == MAX_EXP && a[22:0] == 0);
        inf_b = (exp_b == MAX_EXP && b[22:0] == 0);
        nan_a = (exp_a == MAX_EXP && a[22:0] != 0);
        nan_b = (exp_b == MAX_EXP && b[22:0] != 0);
    end

    // Stage 2: Exponent Calculation
    reg [EXP_WIDTH:0] exp_sum;
    always @(*) begin
        if (zero_a || zero_b) exp_sum = 0;
        else if (inf_a || inf_b) exp_sum = MAX_EXP;
        else exp_sum = exp_a + exp_b - BIAS;
    end

    // Stage 3: Mantissa Multiplication
    reg [2*MANT_WIDTH+1:0] mant_product;
    always @(posedge clk or posedge rst) begin
        if (rst) mant_product <= 0;
        else mant_product <= mant_a * mant_b;
    end

    // Stage 4: Normalization and Rounding
    reg [MANT_WIDTH:0] mantissa_norm;
    reg [EXP_WIDTH:0] exp_norm;
    reg round_bit;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mantissa_norm <= 0;
            exp_norm <= 0;
        end else begin
            if (mant_product[2*MANT_WIDTH+1]) begin
                mantissa_norm <= mant_product[2*MANT_WIDTH:MANT_WIDTH+1];
                round_bit <= mant_product[MANT_WIDTH];
                exp_norm <= exp_sum + 1;
            end else begin
                mantissa_norm <= mant_product[2*MANT_WIDTH-1:MANT_WIDTH];
                round_bit <= mant_product[MANT_WIDTH-1];
                exp_norm <= exp_sum;
            end
        end
    end

    // Implementing round-to-nearest-even
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mantissa_norm <= 0;
        end else begin
            if (round_bit && mantissa_norm[0]) begin
                mantissa_norm <= mantissa_norm + 1;
            end
        end
    end

    // Stage 5: Special Cases and Result Packing
    reg [31:0] result_next;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
        end else begin
            // Prioritize NaN handling
            if (nan_a || nan_b) begin
                result_next <= CANONICAL_NAN; // Fix: Prioritize NaN when either operand is NaN
            end else if ((inf_a && zero_b) || (inf_b && zero_a)) begin
                result_next <= CANONICAL_NAN; // Fix: Return NaN for 0 * ∞
            end else if (inf_a || inf_b) begin
                result_next <= {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}}; // Handle infinities
            end else if (zero_a || zero_b) begin
                result_next <= {sign_a ^ sign_b, ZERO_EXP_MANT}; // Handle zeros
            end else if (exp_norm >= MAX_EXP) begin
                result_next <= {sign_a ^ sign_b, MAX_EXP, {MANT_WIDTH{1'b0}}}; // Overflow
            end else if (exp_norm < MIN_EXP) begin
                result_next <= {sign_a ^ sign_b, ZERO_EXP_MANT}; // Underflow
            end else begin
                result_next <= {sign_a ^ sign_b, exp_norm[EXP_WIDTH-1:0], mantissa_norm[MANT_WIDTH-1:0]};
            end

            result <= result_next;
        end
    end

    // Pipeline valid signal management
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0;
        end else begin
            valid_pipeline <= {valid_pipeline[LATENCY-2:0], valid_in};
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 0;
        end else begin
            valid_out <= valid_pipeline[LATENCY-1];
        end
    end

endmodule