`timescale 1ns/1ps

// Module for pipelined floating-point adder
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

    // Internal signals for pipeline stages
    reg [31:0] stage1_a, stage1_b;
    reg [31:0] stage2_a, stage2_b;
    reg [31:0] stage3_sum;
    reg [31:0] stage4_norm;
    reg [31:0] stage5_rounded;

    reg valid_stage1, valid_stage2, valid_stage3, valid_stage4, valid_stage5;

    // Internal signals for unpacking
    reg sign_a, sign_b;
    reg [7:0] exp_a, exp_b;
    reg [23:0] frac_a, frac_b;

    // Constants for floating-point format
    localparam SIGN_BITS = 1;
    localparam EXP_BITS = 8;
    localparam FRAC_BITS = 23;
    localparam BIAS = 127;

    // Stage 1: Unpack operands and check special cases
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage1 <= 1'b0;
        end else if (valid_in) begin
            // Unpack operands into sign, exponent, and fraction
            sign_a <= a[31];
            exp_a <= a[30:23];
            frac_a <= {1'b1, a[22:0]};  // Implicit leading 1

            sign_b <= b[31];
            exp_b <= b[30:23];
            frac_b <= {1'b1, b[22:0]};  // Implicit leading 1

            // Check for NaN, infinity, zero
            if (exp_a == 8'hFF) begin
                if (frac_a[22:0] != 0) begin
                    // NaN detected
                    stage1_a <= 32'h7FC00000; // Default NaN
                end else begin
                    // Infinity detected
                    stage1_a <= {sign_a, 8'hFF, 23'd0};
                end
            end else begin
                stage1_a <= a;
            end

            if (exp_b == 8'hFF) begin
                if (frac_b[22:0] != 0) begin
                    // NaN detected
                    stage1_b <= 32'h7FC00000; // Default NaN
                end else begin
                    // Infinity detected
                    stage1_b <= {sign_b, 8'hFF, 23'd0};
                end
            end else begin
                stage1_b <= b;
            end

            valid_stage1 <= 1'b1;
        end else begin
            valid_stage1 <= 1'b0;
        end
    end

    // Stage 2: Exponent alignment and significand shift
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage2 <= 1'b0;
        end else if (valid_stage1) begin
            if (exp_a > exp_b) begin
                stage2_a <= frac_a;
                stage2_b <= frac_b >> (exp_a - exp_b);
            end else begin
                stage2_a <= frac_a >> (exp_b - exp_a);
                stage2_b <= frac_b;
            end
            valid_stage2 <= 1'b1;
        end else begin
            valid_stage2 <= 1'b0;
        end
    end

    // Stage 3: Significand addition/subtraction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage3 <= 1'b0;
        end else if (valid_stage2) begin
            if (sign_a == sign_b) begin
                stage3_sum <= stage2_a + stage2_b; // Addition
            end else begin
                stage3_sum <= (stage2_a > stage2_b) ? stage2_a - stage2_b : stage2_b - stage2_a; // Subtraction
            end
            valid_stage3 <= 1'b1;
        end else begin
            valid_stage3 <= 1'b0;
        end
    end

    // Stage 4: Normalization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage4 <= 1'b0;
        end else if (valid_stage3) begin
            // Normalize the result
            if (stage3_sum[23] == 0) begin
                // Shift left until MSB is 1
                stage4_norm <= stage3_sum << 1;
                // Adjust exponent accordingly (simplified)
                stage4_norm[30:23] <= stage4_norm[30:23] - 1;
            end else begin
                stage4_norm <= stage3_sum;
            end
            valid_stage4 <= 1'b1;
        end else begin
            valid_stage4 <= 1'b0;
        end
    end

    // Stage 5: Rounding and packing
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_stage5 <= 1'b0;
            valid_out <= 1'b0;
        end else if (valid_stage4) begin
            // Pack the final result according to IEEE-754
            // Rounding logic (simplified)
            if (stage4_norm[0] == 1) begin
                stage5_rounded <= stage4_norm + 1;
            end else begin
                stage5_rounded <= stage4_norm;
            end

            // Pack the result
            result[31] <= sign_a; // Assume sign of a for now
            result[30:23] <= stage4_norm[30:23]; // Exponent
            result[22:0] <= stage5_rounded[22:0]; // Fraction

            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end

endmodule