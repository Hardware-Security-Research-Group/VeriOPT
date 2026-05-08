`timescale 1ns/1ps

// Module for pipelined floating-point multiplier
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,        // IEEE-754 single-precision operand A
    input [31:0] b,        // IEEE-754 single-precision operand B
    input valid_in,        // Input valid signal
    output reg [31:0] result,  // IEEE-754 result of a × b
    output reg valid_out   // Output valid (aligned with pipeline latency)
);

    // Parameter Definitions
    parameter EXP_WIDTH = 8;
    parameter MANT_WIDTH = 23;
    parameter TOTAL_WIDTH = 32;
    parameter BIAS = 127;  // 2^(EXP_WIDTH - 1) - 1
    parameter MAX_EXP = 255;  // 2^EXP_WIDTH - 1
    parameter MIN_EXP = 1;
    parameter CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {MANT_WIDTH-1{1'b0}}};
    parameter ZERO_EXP_MANT = {{EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};

    // Registers for pipeline stages
    reg [31:0] reg_a [0:LATENCY-1];
    reg [31:0] reg_b [0:LATENCY-1];
    reg [31:0] reg_result [0:LATENCY-1];
    reg reg_valid [0:LATENCY-1];

    // Step 1: Input Unpacking
    wire sign_a = a[31];
    wire sign_b = b[31];
    wire [EXP_WIDTH-1:0] exp_a = a[30:23];
    wire [EXP_WIDTH-1:0] exp_b = b[30:23];
    wire [MANT_WIDTH-1:0] frac_a = a[22:0];
    wire [MANT_WIDTH-1:0] frac_b = b[22:0];
    wire sign = sign_a ^ sign_b;  // XOR for sign of the result
    wire is_nan_a = (exp_a == MAX_EXP) && (frac_a != 0);
    wire is_nan_b = (exp_b == MAX_EXP) && (frac_b != 0);
    wire is_inf_a = (exp_a == MAX_EXP) && (frac_a == 0);
    wire is_inf_b = (exp_b == MAX_EXP) && (frac_b == 0);
    wire is_zero_a = (exp_a == 0) && (frac_a == 0);
    wire is_zero_b = (exp_b == 0) && (frac_b == 0);

    // Step 2: Exponent Calculation
    reg [EXP_WIDTH:0] exp;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exp <= 0;  // Fix: Initialize on reset
        end else begin
            if (exp_a == 0 && exp_b == 0) begin
                exp <= MIN_EXP + MIN_EXP - BIAS;
            end else if (exp_a == 0) begin
                exp <= MIN_EXP + exp_b - BIAS;
            end else if (exp_b == 0) begin
                exp <= exp_a + MIN_EXP - BIAS;
            end else begin
                exp <= exp_a + exp_b - BIAS;
            end
        end
    end

    // Step 3: Mantissa Multiplication and Normalization
    reg [47:0] product;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;  // Fix: Initialize on reset
        end else begin
            product <= {1'b1, frac_a} * {1'b1, frac_b};  // 24x24 multiplication
        end
    end

    reg [MANT_WIDTH-1:0] mantissa;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mantissa <= 0;  // Fix: Initialize on reset
        end else begin
            if (product[47]) begin
                mantissa <= product[47:24];
                exp <= exp + 1;
            end else begin
                mantissa <= product[46:23];
            end
        end
    end

    // Step 4: Rounding and Overflow/Underflow Detection
    reg [EXP_WIDTH:0] final_exp;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_exp <= 0;  // Fix: Initialize on reset
        end else begin
            if (exp >= MAX_EXP) begin
                final_exp <= MAX_EXP;
            end else if (exp < MIN_EXP) begin
                final_exp <= 0;
            end else begin
                final_exp <= exp;
            end
        end
    end

    // Step 5: Special Cases Handling and Packing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            reg_result[LATENCY-1] <= 0;  // Fix: Initialize on reset
            valid_out <= 0;  // Fix: Initialize on reset
        end else begin
            if (is_nan_a || is_nan_b || (is_zero_a && is_inf_b) || (is_inf_a && is_zero_b)) begin
                reg_result[LATENCY-1] <= CANONICAL_NAN;
            end else if (is_inf_a || is_inf_b) begin
                reg_result[LATENCY-1] <= {sign, MAX_EXP, {MANT_WIDTH{1'b0}}};
            end else if (is_zero_a || is_zero_b) begin
                reg_result[LATENCY-1] <= {sign, ZERO_EXP_MANT};
            end else begin
                reg_result[LATENCY-1] <= {sign, final_exp[EXP_WIDTH-1:0], mantissa};
            end
            valid_out <= reg_valid[LATENCY-1];
        end
    end

    // Pipeline control
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < LATENCY; i = i + 1) begin
                reg_a[i] <= 0;  // Fix: Initialize on reset
                reg_b[i] <= 0;  // Fix: Initialize on reset
                reg_result[i] <= 0;  // Fix: Initialize on reset
                reg_valid[i] <= 0;  // Fix: Initialize on reset
            end
        end else begin
            // Fix: Correctly propagate data and valid signals through the pipeline
            for (i = 0; i < LATENCY-1; i = i + 1) begin
                reg_a[i+1] <= reg_a[i];
                reg_b[i+1] <= reg_b[i];
                reg_result[i+1] <= reg_result[i];
                reg_valid[i+1] <= reg_valid[i];
            end
            reg_a[0] <= a;
            reg_b[0] <= b;
            reg_valid[0] <= valid_in;
        end
    end

endmodule