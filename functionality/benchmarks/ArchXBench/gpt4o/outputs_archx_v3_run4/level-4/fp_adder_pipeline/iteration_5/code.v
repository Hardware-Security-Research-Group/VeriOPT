`timescale 1ns/1ns

// Module for unpacking IEEE-754 single-precision floating-point numbers
module unpack_fp (
    input [31:0] fp_in,
    output reg sign,
    output reg [7:0] exponent,
    output reg [23:0] significand,
    output reg is_nan,
    output reg is_inf,
    output reg is_zero
);
    always @(*) begin
        sign = fp_in[31];
        exponent = fp_in[30:23];
        significand = (exponent == 8'h00) ? {1'b0, fp_in[22:0]} : {1'b1, fp_in[22:0]}; // Handle denormal numbers
        is_nan = (exponent == 8'hFF) && (fp_in[22:0] != 0);
        is_inf = (exponent == 8'hFF) && (fp_in[22:0] == 0);
        is_zero = (exponent == 8'h00) && (fp_in[22:0] == 0);
    end
endmodule

// Main pipelined floating-point adder module
module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output reg [31:0] result,
    output reg valid_out
);

    // Intermediate pipeline registers
    reg [31:0] a_reg [0:LATENCY-1];
    reg [31:0] b_reg [0:LATENCY-1];
    reg add_sub_reg [0:LATENCY-1];
    reg valid_reg [0:LATENCY-1];

    // Stage 1: Unpack Operands
    wire sign_a, sign_b;
    wire [7:0] exp_a, exp_b;
    wire [23:0] sig_a, sig_b;
    wire is_nan_a, is_nan_b, is_inf_a, is_inf_b, is_zero_a, is_zero_b;
    
    unpack_fp unpack_a (.fp_in(a), .sign(sign_a), .exponent(exp_a), .significand(sig_a),
                        .is_nan(is_nan_a), .is_inf(is_inf_a), .is_zero(is_zero_a));
    unpack_fp unpack_b (.fp_in(b), .sign(sign_b), .exponent(exp_b), .significand(sig_b),
                        .is_nan(is_nan_b), .is_inf(is_inf_b), .is_zero(is_zero_b));

    // Other pipeline stage signals
    reg [7:0] exp_diff;
    reg [23:0] aligned_sig_a, aligned_sig_b;
    reg [25:0] result_sig; // Increased width for rounding bit
    reg [7:0] result_exp;
    reg result_sign;

    // Initial pipeline register assignments
    integer i;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < LATENCY; i = i + 1) begin
                a_reg[i] <= 32'b0;
                b_reg[i] <= 32'b0;
                add_sub_reg[i] <= 1'b0;
                valid_reg[i] <= 1'b0;
            end
        end else begin
            // Shift pipeline
            for (i = LATENCY-1; i > 0; i = i - 1) begin
                a_reg[i] <= a_reg[i-1];
                b_reg[i] <= b_reg[i-1];
                add_sub_reg[i] <= add_sub_reg[i-1];
                valid_reg[i] <= valid_reg[i-1];
            end

            // Load inputs into pipeline
            a_reg[0] <= a;
            b_reg[0] <= b;
            add_sub_reg[0] <= add_sub;
            valid_reg[0] <= valid_in;
        end
    end

    // Stage 2: Exponent Alignment
    always @(*) begin
        if (exp_a > exp_b) begin
            exp_diff = exp_a - exp_b;
            aligned_sig_a = sig_a;
            aligned_sig_b = sig_b >> exp_diff;
        end else begin
            exp_diff = exp_b - exp_a;
            aligned_sig_a = sig_a >> exp_diff;
            aligned_sig_b = sig_b;
        end
    end

    // Stage 3: Add/Subtract Significands
    always @(*) begin
        if (add_sub_reg[0] ^ (sign_a != sign_b)) begin
            // Perform subtraction
            if (aligned_sig_a >= aligned_sig_b) begin
                result_sig = {1'b0, aligned_sig_a} - {1'b0, aligned_sig_b}; // Use 1 extra bit for rounding
                result_sign = sign_a;
            end else begin
                result_sig = {1'b0, aligned_sig_b} - {1'b0, aligned_sig_a};
                result_sign = sign_b;
            end
        end else begin
            // Perform addition
            result_sig = {1'b0, aligned_sig_a} + {1'b0, aligned_sig_b};
            result_sign = sign_a;
        end
    end

    // Stage 4: Normalize Result
    always @(*) begin
        result_exp = exp_a > exp_b ? exp_a : exp_b;
        if (result_sig[25]) begin
            result_sig = result_sig >> 1;
            result_exp = result_exp + 1;
        end else begin
            while (!result_sig[24] && result_exp > 0) begin
                result_sig = result_sig << 1;
                result_exp = result_exp - 1;
            end
        end
    end

    // Stage 5: Round and Pack
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 32'b0;
            valid_out <= 1'b0;
        end else if (valid_reg[LATENCY-1]) begin
            // Apply rounding (round-to-nearest-even)
            if (result_sig[1] && (result_sig[0] || result_sig[2])) begin
                result_sig = result_sig + 1;
                if (result_sig[25]) begin
                    result_sig = result_sig >> 1;
                    result_exp = result_exp + 1;
                end
            end

            // Handle special cases
            if (is_nan_a || is_nan_b) begin
                result <= {1'b0, 8'hFF, 23'b1}; // NaN
            end else if (is_inf_a || is_inf_b) begin
                if (is_inf_a && is_inf_b && sign_a != sign_b) begin
                    result <= {1'b0, 8'hFF, 23'b1}; // NaN from +inf -inf
                end else begin
                    result <= {result_sign, 8'hFF, 23'b0}; // Infinity
                end
            end else if (is_zero_a && is_zero_b) begin
                result <= {1'b0, 31'b0}; // +0.0
            end else begin
                // Pack result into IEEE-754 format
                result <= {result_sign, result_exp, result_sig[23:1]};
            end

            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end

endmodule