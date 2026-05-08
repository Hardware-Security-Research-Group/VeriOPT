`timescale 1ns/1ps

// Helper module for unpacking
module unpack_fp(
    input [31:0] fp_in,
    output sign,
    output [7:0] exp,
    output [23:0] frac
);
    assign sign = fp_in[31];
    assign exp = fp_in[30:23];
    assign frac = (exp != 0) ? {1'b1, fp_in[22:0]} : {1'b0, fp_in[22:0]}; // Handle denormalized numbers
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

    // Stage 1: Unpack operands and handle special cases
    wire sign_a, sign_b;
    wire [7:0] exp_a, exp_b;
    wire [23:0] frac_a, frac_b;

    unpack_fp unpack_a (.fp_in(a), .sign(sign_a), .exp(exp_a), .frac(frac_a));
    unpack_fp unpack_b (.fp_in(b), .sign(sign_b), .exp(exp_b), .frac(frac_b));

    // Pipeline registers for Stage 1 outputs
    reg sign_a_1, sign_b_1, add_sub_1;
    reg [7:0] exp_a_1, exp_b_1;
    reg [23:0] frac_a_1, frac_b_1;
    reg valid_1, zero_a_1, zero_b_1, inf_a_1, inf_b_1, nan_a_1, nan_b_1;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {sign_a_1, sign_b_1, add_sub_1, exp_a_1, exp_b_1, frac_a_1, frac_b_1, valid_1} <= 0;
            {zero_a_1, zero_b_1, inf_a_1, inf_b_1, nan_a_1, nan_b_1} <= 0;
        end else if (valid_in) begin
            sign_a_1 <= sign_a;
            sign_b_1 <= sign_b;
            add_sub_1 <= add_sub;
            exp_a_1 <= exp_a;
            exp_b_1 <= exp_b;
            frac_a_1 <= frac_a;
            frac_b_1 <= frac_b;
            zero_a_1 <= (exp_a == 0 && frac_a == 0);
            zero_b_1 <= (exp_b == 0 && frac_b == 0);
            inf_a_1 <= (exp_a == 8'hFF && frac_a == 0);
            inf_b_1 <= (exp_b == 8'hFF && frac_b == 0);
            nan_a_1 <= (exp_a == 8'hFF && frac_a != 0);
            nan_b_1 <= (exp_b == 8'hFF && frac_b != 0);
            valid_1 <= valid_in;
        end
    end

    // Stage 2: Exponent alignment and significand shift
    reg [7:0] exp_diff_2;
    reg [23:0] frac_a_2, frac_b_2;
    reg sign_a_2, sign_b_2, add_sub_2;
    reg valid_2;
    reg zero_a_2, zero_b_2, inf_a_2, inf_b_2, nan_a_2, nan_b_2;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {exp_diff_2, frac_a_2, frac_b_2, sign_a_2, sign_b_2, add_sub_2, valid_2} <= 0;
            {zero_a_2, zero_b_2, inf_a_2, inf_b_2, nan_a_2, nan_b_2} <= 0;
        end else if (valid_1) begin
            if (exp_a_1 > exp_b_1) begin
                exp_diff_2 <= exp_a_1 - exp_b_1;
                frac_a_2 <= frac_a_1;
                frac_b_2 <= frac_b_1 >> (exp_a_1 - exp_b_1);
            end else begin
                exp_diff_2 <= exp_b_1 - exp_a_1;
                frac_a_2 <= frac_a_1 >> (exp_b_1 - exp_a_1);
                frac_b_2 <= frac_b_1;
            end
            sign_a_2 <= sign_a_1;
            sign_b_2 <= sign_b_1;
            add_sub_2 <= add_sub_1;
            valid_2 <= valid_1;
            zero_a_2 <= zero_a_1;
            zero_b_2 <= zero_b_1;
            inf_a_2 <= inf_a_1;
            inf_b_2 <= inf_b_1;
            nan_a_2 <= nan_a_1;
            nan_b_2 <= nan_b_1;
        end
    end

    // Stage 3: Add/subtract significands
    reg [24:0] sum_3;
    reg [7:0] exp_3;
    reg sign_3;
    reg valid_3;
    reg zero_a_3, zero_b_3, inf_a_3, inf_b_3, nan_a_3, nan_b_3;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {sum_3, exp_3, sign_3, valid_3} <= 0;
            {zero_a_3, zero_b_3, inf_a_3, inf_b_3, nan_a_3, nan_b_3} <= 0;
        end else if (valid_2) begin
            if (add_sub_2) begin
                if (sign_a_2 == sign_b_2) begin
                    sum_3 <= frac_a_2 + frac_b_2;
                    sign_3 <= sign_a_2;
                end else if (frac_a_2 >= frac_b_2) begin
                    sum_3 <= frac_a_2 - frac_b_2;
                    sign_3 <= sign_a_2;
                end else begin
                    sum_3 <= frac_b_2 - frac_a_2;
                    sign_3 <= sign_b_2;
                end
            end else begin
                if (sign_a_2 == sign_b_2) begin
                    sum_3 <= frac_a_2 - frac_b_2;
                    sign_3 <= sign_a_2;
                end else if (frac_a_2 >= frac_b_2) begin
                    sum_3 <= frac_a_2 + frac_b_2;
                    sign_3 <= sign_a_2;
                end else begin
                    sum_3 <= frac_b_2 + frac_a_2;
                    sign_3 <= sign_b_2;
                end
            end
            exp_3 <= (exp_a_1 > exp_b_1) ? exp_a_1 : exp_b_1;
            valid_3 <= valid_2;
            zero_a_3 <= zero_a_2;
            zero_b_3 <= zero_b_2;
            inf_a_3 <= inf_a_2;
            inf_b_3 <= inf_b_2;
            nan_a_3 <= nan_a_2;
            nan_b_3 <= nan_b_2;
        end
    end

    // Stage 4: Normalize result
    reg [7:0] exp_4;
    reg [23:0] frac_4;
    reg sign_4;
    reg valid_4;
    reg zero_a_4, zero_b_4, inf_a_4, inf_b_4, nan_a_4, nan_b_4;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {exp_4, frac_4, sign_4, valid_4} <= 0;
            {zero_a_4, zero_b_4, inf_a_4, inf_b_4, nan_a_4, nan_b_4} <= 0;
        end else if (valid_3) begin
            if (sum_3[24]) begin
                frac_4 <= sum_3[24:1];
                exp_4 <= exp_3 + 1;
            end else begin
                frac_4 <= sum_3[23:0];
                exp_4 <= exp_3;
            end
            sign_4 <= sign_3;
            valid_4 <= valid_3;
            zero_a_4 <= zero_a_3;
            zero_b_4 <= zero_b_3;
            inf_a_4 <= inf_a_3;
            inf_b_4 <= inf_b_3;
            nan_a_4 <= nan_a_3;
            nan_b_4 <= nan_b_3;
        end
    end

    // Stage 5: Round and pack result
    reg [31:0] result_5;
    reg valid_5;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            {result_5, valid_5} <= 0;
        end else if (valid_4) begin
            if (nan_a_4 || nan_b_4) begin
                result_5 <= {1'b0, 8'hFF, 1'b1, 22'd0}; // NaN propagation
            end else if (inf_a_4 || inf_b_4) begin
                result_5 <= {sign_4, 8'hFF, 23'd0}; // Infinity propagation
            end else if (zero_a_4 && zero_b_4) begin
                result_5 <= {sign_4, 8'h00, 23'd0}; // Zero propagation
            end else begin
                // Implement round-to-nearest-even
                if (frac_4[0]) begin
                    result_5 <= {sign_4, exp_4, frac_4[22:0] + 23'd1}; // Explicitly define the width
                end else begin
                    result_5 <= {sign_4, exp_4, frac_4[22:0]};
                end
            end
            valid_5 <= valid_4;
        end
    end

    // Final output assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
            valid_out <= 0;
        end else begin
            result <= result_5;
            valid_out <= valid_5;
        end
    end

endmodule