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
    reg [24:0] frac_a, frac_b; // 24 bits to handle carry

    // Internal signals for special case handling
    reg is_nan_a, is_nan_b;
    reg is_inf_a, is_inf_b;
    reg is_zero_a, is_zero_b;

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
            frac_a <= (exp_a == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]};  // Handle denormalized numbers

            sign_b <= b[31];
            exp_b <= b[30:23];
            frac_b <= (exp_b == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]};  // Handle denormalized numbers

            // Check for special cases
            is_nan_a <= (exp_a == 8'hFF && frac_a[22:0] != 0);
            is_inf_a <= (exp_a == 8'hFF && frac_a[22:0] == 0);
            is_zero_a <= (exp_a == 0 && frac_a[22:0] == 0);

            is_nan_b <= (exp_b == 8'hFF && frac_b[22:0] != 0);
            is_inf_b <= (exp_b == 8'hFF && frac_b[22:0] == 0);
            is_zero_b <= (exp_b == 0 && frac_b[22:0] == 0);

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
                exp_b <= exp_a; // Align exponents
            end else begin
                stage2_a <= frac_a >> (exp_b - exp_a);
                stage2_b <= frac_b;
                exp_a <= exp_b; // Align exponents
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
                if (stage2_a > stage2_b) begin
                    stage3_sum <= stage2_a - stage2_b;
                end else begin
                    stage3_sum <= stage2_b - stage2_a;
                    sign_a <= sign_b; // Flip sign if b is larger
                end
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
            if (stage3_sum[24] == 1) begin
                // Shift right if overflow
                stage4_norm <= stage3_sum >> 1;
                exp_a <= exp_a + 1;
            end else begin
                // Shift left until MSB is 1
                while (stage4_norm[23] == 0 && stage4_norm != 0) begin
                    stage4_norm <= stage4_norm << 1;
                    exp_a <= exp_a - 1;
                end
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
            // Rounding logic (round-to-nearest-even)
            if (stage4_norm[0] == 1) begin
                stage5_rounded <= stage4_norm + 1;
            end else begin
                stage5_rounded <= stage4_norm;
            end

            // Pack the result
            if (is_nan_a || is_nan_b) begin
                result <= 32'h7FC00000; // Default NaN
            end else if (is_inf_a || is_inf_b) begin
                result <= {sign_a, 8'hFF, 23'd0}; // Infinity with sign
            end else if (is_zero_a && is_zero_b) begin
                result <= 32'h00000000; // Zero
            end else begin
                // Normal operation result
                result[31] <= sign_a; // Assume sign of a for now
                result[30:23] <= exp_a; // Normalized exponent
                result[22:0] <= stage5_rounded[22:0]; // Normalized fraction
            end

            valid_out <= 1'b1;
        end else begin
            valid_out <= 1'b0;
        end
    end

endmodule