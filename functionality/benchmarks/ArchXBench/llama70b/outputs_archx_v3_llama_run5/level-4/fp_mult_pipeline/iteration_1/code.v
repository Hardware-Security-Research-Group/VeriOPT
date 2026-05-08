// Define constants for IEEE-754 single-precision floating-point format
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS (1 << (`EXP_WIDTH - 1)) - 1
`define MAX_EXP (1 << `EXP_WIDTH) - 1
`define MIN_EXP 1

// Define a module for the mantissa multiplier
module mantissa_multiplier(
    input [23:0] a,
    input [23:0] b,
    output [47:0] product
);
    assign product = a * b;
endmodule

// Define a module for the exponent calculator
module exponent_calculator(
    input [7:0] a_exp,
    input [7:0] b_exp,
    output [7:0] result_exp
);
    assign result_exp = a_exp + b_exp - `BIAS;
endmodule

// Define a module for the normalizer
module normalizer(
    input [47:0] product,
    input [7:0] exp,
    output [23:0] result_mantissa,
    output [7:0] result_exp
);
    wire [47:0] shifted_product;
    assign shifted_product = product >> 24;
    assign result_mantissa = shifted_product[23:0];
    assign result_exp = exp + (product[47] ? 1 : 0);
endmodule

// Define a module for the rounder
module rounder(
    input [23:0] mantissa,
    output [23:0] result_mantissa
);
    assign result_mantissa = mantissa + (mantissa[0] ? 1 : 0);
endmodule

// Define a module for the result packer
module result_packer(
    input sign,
    input [7:0] exp,
    input [23:0] mantissa,
    output [31:0] result
);
    assign result = {sign, exp, mantissa};
endmodule

// Define the main module
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input valid_in,
    output [31:0] result,
    output valid_out
);

    // Input unpacking
    wire sign_a;
    wire [7:0] exp_a;
    wire [23:0] mantissa_a;
    assign sign_a = a[31];
    assign exp_a = a[30:23];
    assign mantissa_a = a[22:0];

    wire sign_b;
    wire [7:0] exp_b;
    wire [23:0] mantissa_b;
    assign sign_b = b[31];
    assign exp_b = b[30:23];
    assign mantissa_b = b[22:0];

    // Calculate the sign of the result
    wire sign_result;
    assign sign_result = sign_a ^ sign_b;

    // Check for special cases (NaN, infinity, zero)
    wire is_nan_a;
    wire is_nan_b;
    wire is_infinity_a;
    wire is_infinity_b;
    wire is_zero_a;
    wire is_zero_b;
    assign is_nan_a = (exp_a == `MAX_EXP && mantissa_a != 0);
    assign is_nan_b = (exp_b == `MAX_EXP && mantissa_b != 0);
    assign is_infinity_a = (exp_a == `MAX_EXP && mantissa_a == 0);
    assign is_infinity_b = (exp_b == `MAX_EXP && mantissa_b == 0);
    assign is_zero_a = (exp_a == 0 && mantissa_a == 0);
    assign is_zero_b = (exp_b == 0 && mantissa_b == 0);

    // Handle special cases
    wire special_case;
    assign special_case = is_nan_a || is_nan_b || is_infinity_a || is_infinity_b || is_zero_a || is_zero_b;

    // Stage 1: Exponent calculation
    wire [7:0] exp_result;
    exponent_calculator exp_calc(
        .a_exp(exp_a),
        .b_exp(exp_b),
        .result_exp(exp_result)
    );

    // Stage 2: Mantissa multiplication
    wire [47:0] product;
    mantissa_multiplier mult(
        .a(mantissa_a),
        .b(mantissa_b),
        .product(product)
    );

    // Stage 3: Normalization
    wire [23:0] normalized_mantissa;
    wire [7:0] normalized_exp;
    normalizer norm(
        .product(product),
        .exp(exp_result),
        .result_mantissa(normalized_mantissa),
        .result_exp(normalized_exp)
    );

    // Stage 4: Rounding
    wire [23:0] rounded_mantissa;
    rounder round(
        .mantissa(normalized_mantissa),
        .result_mantissa(rounded_mantissa)
    );

    // Stage 5: Result packing
    wire [31:0] packed_result;
    result_packer pack(
        .sign(sign_result),
        .exp(normalized_exp),
        .mantissa(rounded_mantissa),
        .result(packed_result)
    );

    // Handle special cases
    reg [31:0] special_case_result;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            special_case_result <= 0;
        end else if (special_case) begin
            // Handle special cases
            if (is_nan_a || is_nan_b) begin
                // NaN
                special_case_result <= 32'h7FC00000;
            end else if (is_infinity_a || is_infinity_b) begin
                // Infinity
                special_case_result <= 32'h7F800000;
            end else if (is_zero_a || is_zero_b) begin
                // Zero
                special_case_result <= 32'h00000000;
            end
        end else begin
            special_case_result <= packed_result;
        end
    end

    // Pipeline registers
    reg [31:0] stage1_result;
    reg [31:0] stage2_result;
    reg [31:0] stage3_result;
    reg [31:0] stage4_result;
    reg valid_stage1;
    reg valid_stage2;
    reg valid_stage3;
    reg valid_stage4;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            stage1_result <= 0;
            stage2_result <= 0;
            stage3_result <= 0;
            stage4_result <= 0;
            valid_stage1 <= 0;
            valid_stage2 <= 0;
            valid_stage3 <= 0;
            valid_stage4 <= 0;
        end else begin
            // Stage 1
            stage1_result <= special_case_result;
            valid_stage1 <= valid_in;

            // Stage 2
            stage2_result <= stage1_result;
            valid_stage2 <= valid_stage1;

            // Stage 3
            stage3_result <= stage2_result;
            valid_stage3 <= valid_stage2;

            // Stage 4
            stage4_result <= stage3_result;
            valid_stage4 <= valid_stage3;
        end
    end

    // Output
    assign result = stage4_result;
    assign valid_out = valid_stage4;
endmodule