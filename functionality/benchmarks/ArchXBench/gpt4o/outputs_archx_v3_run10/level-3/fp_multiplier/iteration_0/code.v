`timescale 1ns/1ps

// Floating Point Multiplier Module
module floating_point_multiplier #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Sign + Exponent + Significand
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

    // Constants
    localparam BIAS = (1 << (EXP_WIDTH - 1)) - 1;

    // Intermediate registers and wires
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b; // Including hidden bit
    reg sign_a, sign_b;

    reg [2*EXP_WIDTH:0] exp_sum;
    reg [2*MANT_WIDTH+1:0] mant_product;
    reg product_sign;

    reg [EXP_WIDTH-1:0] normalized_exp;
    reg [MANT_WIDTH:0] normalized_mant;
    reg [MANT_WIDTH:0] rounded_product;
    reg overflow, underflow, invalid;

    // Step 1: Input Extraction
    always @(*) begin
        sign_a = a[WIDTH-1];
        exp_a = a[WIDTH-2:WIDTH-1-EXP_WIDTH];
        mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add implicit leading 1

        sign_b = b[WIDTH-1];
        exp_b = b[WIDTH-2:WIDTH-1-EXP_WIDTH];
        mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add implicit leading 1
    end

    // Step 2: Exponent Addition
    always @(*) begin
        exp_sum = exp_a + exp_b - BIAS;
    end

    // Step 3: Significand Multiplication
    always @(*) begin
        mant_product = mant_a * mant_b;
    end

    // Step 4: Sign Calculation
    always @(*) begin
        product_sign = sign_a ^ sign_b;
    end

    // Step 5: Normalization
    always @(*) begin
        if (mant_product[MANT_WIDTH*2]) begin
            normalized_mant = mant_product[MANT_WIDTH*2:MANT_WIDTH+1];
            normalized_exp = exp_sum + 1;
        end else begin
            normalized_mant = mant_product[MANT_WIDTH*2-1:MANT_WIDTH];
            normalized_exp = exp_sum;
        end
    end

    // Step 6: Rounding
    always @(*) begin
        // Implement various rounding modes based on rnd_mode
        rounded_product = normalized_mant; // Placeholder for rounding logic
    end

    // Step 7: Exception Handling
    always @(*) begin
        overflow = (normalized_exp >= (1 << EXP_WIDTH) - 1);
        underflow = (normalized_exp == 0);
        invalid = 0; // Placeholder for detecting invalid operations
    end

    // Step 8: Output Assignment
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0;
            exception_flags <= 0;
        end else begin
            product <= {product_sign, normalized_exp, rounded_product[MANT_WIDTH-1:0]};
            exception_flags <= {overflow, underflow, invalid};
        end
    end

endmodule