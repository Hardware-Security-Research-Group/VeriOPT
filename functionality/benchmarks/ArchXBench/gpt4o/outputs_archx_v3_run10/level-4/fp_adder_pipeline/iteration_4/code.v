`timescale 1ns/1ps

// Helper module for unpacking IEEE-754 components
module unpack_fp (
    input [31:0] fp_in,
    output sign,
    output [7:0] exponent,
    output [23:0] significand,
    output is_nan,
    output is_inf,
    output is_zero
);
    assign sign = fp_in[31];
    assign exponent = fp_in[30:23];
    assign significand = {1'b1, fp_in[22:0]}; // Implicit leading 1 for normalized numbers

    // Detect special cases
    assign is_nan = (exponent == 8'b11111111) && (fp_in[22:0] != 0);
    assign is_inf = (exponent == 8'b11111111) && (fp_in[22:0] == 0);
    assign is_zero = (exponent == 8'b00000000) && (fp_in[22:0] == 0);
endmodule

// Helper module for rounding
module round_nearest_even (
    input [24:0] significand,
    output [23:0] rounded_significand
);
    // Implement rounding to nearest even
    assign rounded_significand = significand[24:1] + (significand[0] & significand[1]);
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

    // Internal signals
    reg [31:0] stage_a [0:LATENCY-1];
    reg [31:0] stage_b [0:LATENCY-1];
    reg stage_add_sub [0:LATENCY-1];
    reg stage_valid [0:LATENCY-1];

    // Stage 1: Unpack operands
    wire sign_a, sign_b;
    wire [7:0] exponent_a, exponent_b;
    wire [23:0] significand_a, significand_b;
    wire is_nan_a, is_nan_b;
    wire is_inf_a, is_inf_b;
    wire is_zero_a, is_zero_b;

    unpack_fp unpack_a (
        .fp_in(a),
        .sign(sign_a),
        .exponent(exponent_a),
        .significand(significand_a),
        .is_nan(is_nan_a),
        .is_inf(is_inf_a),
        .is_zero(is_zero_a)
    );

    unpack_fp unpack_b (
        .fp_in(b),
        .sign(sign_b),
        .exponent(exponent_b),
        .significand(significand_b),
        .is_nan(is_nan_b),
        .is_inf(is_inf_b),
        .is_zero(is_zero_b)
    );

    // Stage 1 outputs
    reg stage1_sign_a, stage1_sign_b;
    reg [7:0] stage1_exponent_a, stage1_exponent_b;
    reg [23:0] stage1_significand_a, stage1_significand_b;
    reg stage1_is_nan_a, stage1_is_nan_b;
    reg stage1_is_inf_a, stage1_is_inf_b;
    reg stage1_is_zero_a, stage1_is_zero_b;

    // Stage 2: Exponent alignment and significand shift
    reg [7:0] stage2_exponent_diff;
    reg [23:0] stage2_shifted_significand_a, stage2_shifted_significand_b;

    // Stage 3: Add/Subtract significands
    reg [24:0] stage3_significand_sum;
    reg stage3_sign;

    // Stage 4: Normalize result
    reg [7:0] stage4_exponent;
    reg [23:0] stage4_normalized_significand;

    // Stage 5: Round and pack into IEEE-754 format
    reg [31:0] stage5_result;

    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_out <= 1'b0;
            for (i = 0; i < LATENCY; i = i + 1) begin
                stage_valid[i] <= 1'b0;
            end
        end else begin
            // Shift pipeline stages
            for (i = LATENCY-1; i > 0; i = i - 1) begin
                stage_a[i] <= stage_a[i-1];
                stage_b[i] <= stage_b[i-1];
                stage_add_sub[i] <= stage_add_sub[i-1];
                stage_valid[i] <= stage_valid[i-1];
            end

            // Load inputs into stage 0
            if (valid_in) begin
                stage_a[0] <= a;
                stage_b[0] <= b;
                stage_add_sub[0] <= add_sub;
                stage_valid[0] <= valid_in;
            end else begin
                stage_valid[0] <= 1'b0;
            end

            // Stage 1 processing: Handle special cases
            stage1_sign_a <= sign_a;
            stage1_sign_b <= sign_b;
            stage1_exponent_a <= exponent_a;
            stage1_exponent_b <= exponent_b;
            stage1_significand_a <= significand_a;
            stage1_significand_b <= significand_b;
            stage1_is_nan_a <= is_nan_a;
            stage1_is_nan_b <= is_nan_b;
            stage1_is_inf_a <= is_inf_a;
            stage1_is_inf_b <= is_inf_b;
            stage1_is_zero_a <= is_zero_a;
            stage1_is_zero_b <= is_zero_b;

            // Stage 2 processing: Exponent alignment
            if (stage_valid[1]) begin
                if (stage1_is_nan_a || stage1_is_nan_b) begin
                    stage5_result <= {1'b0, 8'b11111111, 23'b1}; // NaN
                end else if (stage1_is_inf_a || stage1_is_inf_b) begin
                    stage5_result <= {stage1_sign_a ^ stage1_sign_b, 8'b11111111, 23'b0}; // Infinity
                end else if (stage1_is_zero_a && stage1_is_zero_b) begin
                    stage5_result <= {stage1_sign_a & stage1_sign_b, 31'b0}; // Zero
                end else if (stage1_exponent_a > stage1_exponent_b) begin
                    stage2_exponent_diff <= stage1_exponent_a - stage1_exponent_b;
                    stage2_shifted_significand_b <= stage1_significand_b >> stage2_exponent_diff;
                    stage2_shifted_significand_a <= stage1_significand_a;
                end else begin
                    stage2_exponent_diff <= stage1_exponent_b - stage1_exponent_a;
                    stage2_shifted_significand_a <= stage1_significand_a >> stage2_exponent_diff;
                    stage2_shifted_significand_b <= stage1_significand_b;
                end
            end

            // Stage 3 processing: Add/Subtract significands
            if (stage_valid[2]) begin
                if (stage_add_sub[2] == 1'b0) begin
                    // Addition
                    stage3_significand_sum <= stage2_shifted_significand_a + stage2_shifted_significand_b;
                    stage3_sign <= stage1_sign_a;
                end else begin
                    // Subtraction
                    if (stage2_shifted_significand_a > stage2_shifted_significand_b) begin
                        stage3_significand_sum <= stage2_shifted_significand_a - stage2_shifted_significand_b;
                        stage3_sign <= stage1_sign_a;
                    end else begin
                        stage3_significand_sum <= stage2_shifted_significand_b - stage2_shifted_significand_a;
                        stage3_sign <= ~stage1_sign_a; // Adjust sign for subtraction
                    end
                end
            end

            // Stage 4 processing: Normalize result
            if (stage_valid[3]) begin
                if (stage3_significand_sum[24] == 1'b1) begin
                    // Normalized
                    stage4_normalized_significand <= stage3_significand_sum[23:0];
                    stage4_exponent <= stage1_exponent_a + 1;
                end else begin
                    // Denormalized
                    stage4_normalized_significand <= stage3_significand_sum[22:0];
                    stage4_exponent <= stage1_exponent_a;
                end
            end

            // Stage 5 processing: Round and pack
            if (stage_valid[4]) begin
                wire [23:0] rounded_significand;
                // Ensure correct bit-width and instantiate rounding module properly
                round_nearest_even rounding (
                    .significand({1'b0, stage4_normalized_significand}), // Fixed bit-width input
                    .rounded_significand(rounded_significand)
                );
                stage5_result <= {stage3_sign, stage4_exponent, rounded_significand};
            end

            // Update valid_out and result
            valid_out <= stage_valid[LATENCY-1];
            result <= stage5_result;
        end
    end
endmodule