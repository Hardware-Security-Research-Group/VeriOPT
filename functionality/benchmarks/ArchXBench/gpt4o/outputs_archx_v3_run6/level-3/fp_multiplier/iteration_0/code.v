// Floating Point Multiplier Implementation
// This module performs floating point multiplication following IEEE 754 standard
// and handles special cases, normalization, and rounding.

`timescale 1ns/1ps

module floating_point_multiplier #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH // Total width including sign, exponent, and significand
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

// Step 1: Input Parsing and Initialization
wire sign_a = a[WIDTH-1];
wire sign_b = b[WIDTH-1];
wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
wire [MANT_WIDTH:0] mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Add implicit leading 1
wire [MANT_WIDTH:0] mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Add implicit leading 1

// Step 2: Sign Calculation
wire sign_product = sign_a ^ sign_b;

// Step 3: Exponent Addition
wire [EXP_WIDTH:0] exp_sum = exp_a + exp_b - ((1 << (EXP_WIDTH-1)) - 1);

// Step 4: Significand Multiplication
wire [2*MANT_WIDTH+1:0] mant_product = mant_a * mant_b;

// Step 5: Normalization
wire [MANT_WIDTH:0] normalized_mant;
wire [EXP_WIDTH:0] normalized_exp;
wire normalization_shift = mant_product[2*MANT_WIDTH+1]; // Check for leading 1 in product

assign normalized_mant = normalization_shift ? mant_product[2*MANT_WIDTH:MANT_WIDTH+1] : mant_product[2*MANT_WIDTH-1:MANT_WIDTH];
assign normalized_exp = normalization_shift ? exp_sum + 1 : exp_sum;

// Step 6: Rounding
wire [MANT_WIDTH:0] rounded_mant;
wire [EXP_WIDTH:0] final_exp;
assign rounded_mant = normalized_mant + (rnd_mode == 3'b000 ? normalized_mant[MANT_WIDTH] : 0); // Round to nearest
assign final_exp = rounded_mant[MANT_WIDTH] ? normalized_exp + 1 : normalized_exp;

// Step 7: Exception Handling
wire overflow = (final_exp >= (1 << EXP_WIDTH) - 1);
wire underflow = (final_exp == 0);
wire invalid = (exp_a == ((1 << EXP_WIDTH) - 1) || exp_b == ((1 << EXP_WIDTH) - 1)); // NaN or infinity

always @(*) begin
    // Initialize exception flags
    exception_flags = 3'b000;
    if (overflow) exception_flags[0] = 1; // Overflow
    if (underflow) exception_flags[1] = 1; // Underflow
    if (invalid) exception_flags[2] = 1; // Invalid operation
end

// Step 8: Output Construction
always @(*) begin
    if (invalid) begin
        product = {1'b1, {(EXP_WIDTH+MANT_WIDTH){1'b0}}}; // NaN representation
    end else if (overflow) begin
        product = {sign_product, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity representation
    end else if (underflow) begin
        product = {sign_product, {EXP_WIDTH+MANT_WIDTH{1'b0}}}; // Zero representation
    end else begin
        product = {sign_product, final_exp[EXP_WIDTH-1:0], rounded_mant[MANT_WIDTH-1:0]};
    end
end

endmodule