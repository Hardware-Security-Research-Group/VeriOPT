`timescale 1ns/1ps

// Floating-Point Multiplier Module
module fp_mult_pipeline #(
    parameter LATENCY = 5,
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter TOTAL_WIDTH = 32,
    parameter BIAS = 127,
    parameter MAX_EXP = 255,
    parameter MIN_EXP = 1
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Stage 1: Unpack A and B
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b;
    reg sign_a, sign_b;
    reg is_zero_a, is_zero_b, is_nan_a, is_nan_b, is_inf_a, is_inf_b;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_a <= 0;
            exp_b <= 0;
            mant_a <= 0;
            mant_b <= 0;
            sign_a <= 0;
            sign_b <= 0;
            is_zero_a <= 0;
            is_zero_b <= 0;
            is_nan_a <= 0;
            is_nan_b <= 0;
            is_inf_a <= 0;
            is_inf_b <= 0;
        end else if (valid_in) begin
            // Unpack input A
            sign_a <= a[31];
            exp_a <= a[30:23];
            mant_a <= (a[30:23] == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]};
            is_zero_a <= (a[30:0] == 0);
            is_nan_a <= (a[30:23] == MAX_EXP && a[22:0] != 0);
            is_inf_a <= (a[30:23] == MAX_EXP && a[22:0] == 0);

            // Unpack input B
            sign_b <= b[31];
            exp_b <= b[30:23];
            mant_b <= (b[30:23] == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]};
            is_zero_b <= (b[30:0] == 0);
            is_nan_b <= (b[30:23] == MAX_EXP && b[22:0] != 0);
            is_inf_b <= (b[30:23] == MAX_EXP && b[22:0] == 0);
        end
    end

    // Stage 2: Exponent Calculation and Mantissa Multiplication
    reg [EXP_WIDTH:0] exp_sum;
    reg [47:0] mant_product;
    reg sign_result;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp_sum <= 0;
            mant_product <= 0;
            sign_result <= 0;
        end else if (valid_in) begin
            // Calculate combined exponent
            exp_sum <= exp_a + exp_b - BIAS;

            // Multiply mantissas
            mant_product <= mant_a * mant_b;

            // Calculate result sign
            sign_result <= sign_a ^ sign_b;
        end
    end

    // Stage 3: Normalization
    reg [MANT_WIDTH:0] mant_normalized;
    reg [EXP_WIDTH:0] exp_normalized;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mant_normalized <= 0;
            exp_normalized <= 0;
        end else if (valid_in) begin
            // Normalize the mantissa
            if (mant_product[47]) begin
                mant_normalized <= mant_product[46:23];
                exp_normalized <= exp_sum + 1;
            end else begin
                mant_normalized <= mant_product[45:22];
                exp_normalized <= exp_sum;
            end
        end
    end

    // Stage 4: Rounding and Special Case Handling
    reg [EXP_WIDTH:0] final_exp;
    reg [MANT_WIDTH-1:0] final_mant;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_exp <= 0;
            final_mant <= 0;
        end else if (valid_in) begin
            // Round to nearest even (can be expanded for other rounding modes)
            // Implement a simple rounding check
            if (mant_normalized[0] == 1'b1) begin
                final_mant <= mant_normalized[MANT_WIDTH-1:0] + 1'b1;
                if (final_mant == 0) begin
                    exp_normalized <= exp_normalized + 1;
                end
            end else begin
                final_mant <= mant_normalized[MANT_WIDTH-1:0];
            end

            // Special case handling
            if (is_nan_a || is_nan_b || (is_inf_a && is_zero_b) || (is_inf_b && is_zero_a)) begin
                final_exp <= MAX_EXP;
                final_mant <= 23'b1; // NaN
            end else if (is_inf_a || is_inf_b) begin
                final_exp <= MAX_EXP;
                final_mant <= 0; // Infinity
            end else if (is_zero_a || is_zero_b) begin
                final_exp <= 0;
                final_mant <= 0; // Zero
            end else if (exp_normalized >= MAX_EXP) begin
                final_exp <= MAX_EXP;
                final_mant <= 0; // Overflow to Infinity
            end else if (exp_normalized < MIN_EXP) begin
                final_exp <= 0;
                final_mant <= 0; // Underflow to Zero
            end else begin
                final_exp <= exp_normalized;
                final_mant <= mant_normalized[MANT_WIDTH-1:0];
            end
        end
    end

    // Stage 5: Output Packing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else begin
            result <= {sign_result, final_exp[EXP_WIDTH-1:0], final_mant};
        end
    end

    // Valid signal propagation through the pipeline
    reg [LATENCY-1:0] valid_pipe;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipe <= 0;
            valid_out <= 0;
        end else begin
            valid_pipe <= {valid_pipe[LATENCY-2:0], valid_in};
            valid_out <= valid_pipe[LATENCY-1];
        end
    end

endmodule