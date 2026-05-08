`timescale 1ns/1ns

// Helper module for unpacking IEEE-754 single-precision floating-point numbers
module unpack_float(
    input [31:0] fp_in,
    output sign,
    output [7:0] exponent,
    output [23:0] significand,
    output special_case_zero,
    output special_case_nan_inf
);
    assign sign = fp_in[31];
    assign exponent = fp_in[30:23];
    assign significand = (exponent == 8'b0) ? {1'b0, fp_in[22:0]} : {1'b1, fp_in[22:0]}; // Add implicit leading 1 for normalized numbers
    assign special_case_zero = (exponent == 8'b0) && (fp_in[22:0] == 23'b0);
    assign special_case_nan_inf = (exponent == 8'b11111111);
endmodule

// Main module for pipelined floating-point adder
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

    // Pipeline stage registers
    reg [31:0] stage1_a, stage1_b;
    reg [31:0] stage2_a, stage2_b;
    reg [31:0] stage3_result;
    reg [31:0] stage4_result;
    reg [31:0] stage5_result;
    
    reg stage1_valid, stage2_valid, stage3_valid, stage4_valid, stage5_valid;

    // Unpacking operands in Stage 1
    wire [7:0] exp_a, exp_b;
    wire [23:0] sig_a, sig_b;
    wire sign_a, sign_b;
    wire special_zero_a, special_nan_inf_a, special_zero_b, special_nan_inf_b;

    unpack_float unpack_a(.fp_in(a), .sign(sign_a), .exponent(exp_a), .significand(sig_a), .special_case_zero(special_zero_a), .special_case_nan_inf(special_nan_inf_a));
    unpack_float unpack_b(.fp_in(b), .sign(sign_b), .exponent(exp_b), .significand(sig_b), .special_case_zero(special_zero_b), .special_case_nan_inf(special_nan_inf_b));

    // Stage 1: Capture input and unpack
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage1_a <= 0;
            stage1_b <= 0;
            stage1_valid <= 0;
        end else if (valid_in) begin
            stage1_a <= a;
            stage1_b <= b;
            stage1_valid <= 1;
        end else begin
            stage1_valid <= 0;
        end
    end

    // Stage 2: Exponent alignment and significand shift
    reg [24:0] aligned_sig_a, aligned_sig_b;
    reg [7:0] exp_diff, exp_larger;
    reg sign_larger;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage2_a <= 0;
            stage2_b <= 0;
            stage2_valid <= 0;
        end else if (stage1_valid) begin
            // Handle special cases: NaN, infinities, and zero
            if (special_nan_inf_a || special_nan_inf_b) begin
                stage2_a <= 32'h7FC00000; // NaN propagation
                stage2_b <= 32'h7FC00000;
            end else if (special_zero_a) begin
                stage2_a <= stage1_b; // If a is zero, use b
                stage2_b <= stage1_b;
            end else if (special_zero_b) begin
                stage2_a <= stage1_a; // If b is zero, use a
                stage2_b <= stage1_a;
            end else begin
                // Normal alignment process
                if (exp_a > exp_b) begin
                    exp_diff = exp_a - exp_b;
                    aligned_sig_a = {1'b0, sig_a};
                    aligned_sig_b = {1'b0, sig_b} >> exp_diff;
                    exp_larger = exp_a;
                    sign_larger = sign_a;
                end else begin
                    exp_diff = exp_b - exp_a;
                    aligned_sig_a = {1'b0, sig_a} >> exp_diff;
                    aligned_sig_b = {1'b0, sig_b};
                    exp_larger = exp_b;
                    sign_larger = sign_b;
                end
                stage2_a <= {sign_larger, exp_larger, aligned_sig_a[22:0]};
                stage2_b <= {sign_larger, exp_larger, aligned_sig_b[22:0]};
            end
            stage2_valid <= 1;
        end else begin
            stage2_valid <= 0;
        end
    end

    // Stage 3: Add/subtract significands
    reg [24:0] sum_diff;
    reg result_sign;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage3_result <= 0;
            stage3_valid <= 0;
        end else if (stage2_valid) begin
            if (add_sub) begin
                if (aligned_sig_a >= aligned_sig_b) begin
                    sum_diff = aligned_sig_a - aligned_sig_b;
                    result_sign = sign_larger;
                end else begin
                    sum_diff = aligned_sig_b - aligned_sig_a;
                    result_sign = ~sign_larger;
                end
            end else begin
                sum_diff = aligned_sig_a + aligned_sig_b;
                result_sign = sign_larger;
            end
            stage3_result <= {result_sign, exp_larger, sum_diff[22:0]};
            stage3_valid <= 1;
        end else begin
            stage3_valid <= 0;
        end
    end

    // Stage 4: Normalize result
    reg [23:0] normalized_sig;
    reg [7:0] normalized_exp;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage4_result <= 0;
            stage4_valid <= 0;
        end else if (stage3_valid) begin
            if (sum_diff[23]) begin
                normalized_sig = sum_diff[23:0];
                normalized_exp = exp_larger + 1;
            end else begin
                normalized_sig = sum_diff[22:0];
                normalized_exp = exp_larger;
                // Shift left for normalization
                while (normalized_sig[23] == 0 && normalized_exp > 0) begin
                    normalized_sig = normalized_sig << 1;
                    normalized_exp = normalized_exp - 1;
                end
            end
            stage4_result <= {result_sign, normalized_exp, normalized_sig[22:0]};
            stage4_valid <= 1;
        end else begin
            stage4_valid <= 0;
        end
    end

    // Stage 5: Round and pack result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            stage5_result <= 0;
            stage5_valid <= 0;
        end else if (stage4_valid) begin
            // Rounding logic: round to nearest even
            if (normalized_sig[0]) begin
                stage5_result <= {result_sign, normalized_exp, normalized_sig[22:1] + 1'b1}; // Fix applied here
            end else begin
                stage5_result <= {result_sign, normalized_exp, normalized_sig[22:0]};
            end
            stage5_valid <= 1;
        end else begin
            stage5_valid <= 0;
        end
    end

    // Output the result
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else if (stage5_valid) begin
            result <= stage5_result;
            valid_out <= 1;
        end else begin
            valid_out <= 0;
        end
    end

endmodule