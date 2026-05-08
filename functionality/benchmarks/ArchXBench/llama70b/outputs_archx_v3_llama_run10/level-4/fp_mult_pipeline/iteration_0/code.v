// Step 1: Define parameters and constants
parameter LATENCY = 5;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter TOTAL_WIDTH = 32;
parameter BIAS = 2**(EXP_WIDTH-1) - 1;
parameter MAX_EXP = 2**EXP_WIDTH - 1;
parameter MIN_EXP = 1;
parameter CANONICAL_NAN = 32'b00000000_7fffffff;
parameter ZERO_EXP_MANT = 32'b00000000_00000000;

// Step 2: Define helper module for mantissa multiplication
module mantissa_multiplier(
    input [MANT_WIDTH-1:0] a,
    input [MANT_WIDTH-1:0] b,
    output [MANT_WIDTH*2-1:0] product
);
    // Step 3: Multiply the mantissas of A and B
    assign product = a * b;
endmodule

// Step 4: Define helper module for exponent calculation
module exponent_calculator(
    input [EXP_WIDTH-1:0] a_exp,
    input [EXP_WIDTH-1:0] b_exp,
    output [EXP_WIDTH-1:0] exp_result
);
    // Step 5: Calculate the result exponent
    assign exp_result = a_exp + b_exp - BIAS;
endmodule

// Step 6: Define helper module for normalization
module normalizer(
    input [MANT_WIDTH*2-1:0] product,
    output [MANT_WIDTH-1:0] mantissa,
    output [EXP_WIDTH-1:0] exp
);
    // Step 7: Normalize the product
    reg [MANT_WIDTH*2-1:0] product_reg;
    reg [MANT_WIDTH-1:0] mantissa_reg;
    reg [EXP_WIDTH-1:0] exp_reg;
    always @(posedge product) begin
        if (product[MANT_WIDTH*2-1]) begin
            product_reg <= product >> 1;
            exp_reg <= exp + 1;
            mantissa_reg <= product_reg[MANT_WIDTH-1:0];
        end else begin
            product_reg <= product;
            exp_reg <= exp;
            mantissa_reg <= product_reg[MANT_WIDTH-1:0];
        end
    end
    assign mantissa = mantissa_reg;
    assign exp = exp_reg;
endmodule

// Step 8: Define helper module for rounding
module rounder(
    input [MANT_WIDTH-1:0] mantissa,
    output [MANT_WIDTH-1:0] rounded_mantissa
);
    // Step 9: Round the normalized product
    reg [MANT_WIDTH-1:0] rounded_mantissa_reg;
    always @(posedge mantissa) begin
        if (mantissa[MANT_WIDTH-1] == 1 && mantissa[MANT_WIDTH-2] == 0) begin
            rounded_mantissa_reg <= mantissa + 1;
        end else begin
            rounded_mantissa_reg <= mantissa;
        end
    end
    assign rounded_mantissa = rounded_mantissa_reg;
endmodule

// Step 10: Define helper module for special cases
module special_cases(
    input [TOTAL_WIDTH-1:0] a,
    input [TOTAL_WIDTH-1:0] b,
    output [TOTAL_WIDTH-1:0] result
);
    // Step 11: Handle special cases
    reg [TOTAL_WIDTH-1:0] result_reg;
    always @(posedge a or posedge b) begin
        if (a[TOTAL_WIDTH-1] == 1'b1 && b[TOTAL_WIDTH-1] == 1'b1) begin
            // NaN
            result_reg <= CANONICAL_NAN;
        end else if (a[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH] == MAX_EXP && a[MANT_WIDTH-1:0] == 0) begin
            // Infinity
            result_reg <= {a[TOTAL_WIDTH-1], MAX_EXP, {MANT_WIDTH{1'b0}}};
        end else if (b[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH] == MAX_EXP && b[MANT_WIDTH-1:0] == 0) begin
            // Infinity
            result_reg <= {a[TOTAL_WIDTH-1], MAX_EXP, {MANT_WIDTH{1'b0}}};
        end else if (a[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH] == 0 && a[MANT_WIDTH-1:0] == 0) begin
            // Zero
            result_reg <= {a[TOTAL_WIDTH-1], {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
        end else if (b[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH] == 0 && b[MANT_WIDTH-1:0] == 0) begin
            // Zero
            result_reg <= {a[TOTAL_WIDTH-1], {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
        end else begin
            result_reg <= 0;
        end
    end
    assign result = result_reg;
endmodule

// Step 12: Define the main module
module fp_mult_pipeline(
    input clk,
    input rst,
    input [TOTAL_WIDTH-1:0] a,
    input [TOTAL_WIDTH-1:0] b,
    input valid_in,
    output [TOTAL_WIDTH-1:0] result,
    output valid_out
);
    // Step 13: Input unpacking
    reg a_sign, b_sign;
    reg [EXP_WIDTH-1:0] a_exp, b_exp;
    reg [MANT_WIDTH-1:0] a_mant, b_mant;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            a_sign <= 0;
            b_sign <= 0;
            a_exp <= 0;
            b_exp <= 0;
            a_mant <= 0;
            b_mant <= 0;
        end else begin
            a_sign <= a[TOTAL_WIDTH-1];
            b_sign <= b[TOTAL_WIDTH-1];
            a_exp <= a[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH];
            b_exp <= b[EXP_WIDTH+MANT_WIDTH-1:EXP_WIDTH];
            a_mant <= a[MANT_WIDTH-1:0];
            b_mant <= b[MANT_WIDTH-1:0];
        end
    end

    // Step 14: Exponent calculation
    reg [EXP_WIDTH-1:0] exp_result;
    exponent_calculator ec(
        .a_exp(a_exp),
        .b_exp(b_exp),
        .exp_result(exp_result)
    );

    // Step 15: Mantissa multiplication
    reg [MANT_WIDTH*2-1:0] product;
    mantissa_multiplier mm(
        .a(a_mant),
        .b(b_mant),
        .product(product)
    );

    // Step 16: Normalization
    reg [MANT_WIDTH-1:0] mantissa;
    reg [EXP_WIDTH-1:0] exp;
    normalizer n(
        .product(product),
        .mantissa(mantissa),
        .exp(exp)
    );

    // Step 17: Rounding
    reg [MANT_WIDTH-1:0] rounded_mantissa;
    rounder r(
        .mantissa(mantissa),
        .rounded_mantissa(rounded_mantissa)
    );

    // Step 18: Special cases
    reg [TOTAL_WIDTH-1:0] special_case_result;
    special_cases sc(
        .a(a),
        .b(b),
        .result(special_case_result)
    );

    // Step 19: Packing
    reg [TOTAL_WIDTH-1:0] result_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            result_reg <= 0;
        end else if (special_case_result != 0) begin
            result_reg <= special_case_result;
        end else begin
            result_reg <= {a_sign ^ b_sign, exp, rounded_mantissa};
        end
    end
    assign result = result_reg;

    // Step 20: Pipeline control
    reg valid_out_reg;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            valid_out_reg <= 0;
        end else begin
            valid_out_reg <= valid_in;
        end
    end
    assign valid_out = valid_out_reg;
endmodule