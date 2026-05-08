// Floating Point Adder Module
// This module performs floating point addition based on provided specifications.

`timescale 1ns/1ns

// Module for Floating Point Adder
module floating_point_adder #(
    parameter EXP_WIDTH = 8,   // Exponent width
    parameter MANT_WIDTH = 23, // Mantissa width
    parameter WIDTH = 32       // Total width (e.g., 32 for single-precision)
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Rounding mode control
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Step 2: Input Parsing
    wire sign_a = a[WIDTH-1];
    wire sign_b = b[WIDTH-1];
    wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
    wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
    wire [MANT_WIDTH:0] mant_a = {1'b1, a[MANT_WIDTH-1:0]};
    wire [MANT_WIDTH:0] mant_b = {1'b1, b[MANT_WIDTH-1:0]};

    // Step 3: Exponent Alignment
    wire [EXP_WIDTH-1:0] exp_diff = (exp_a > exp_b) ? (exp_a - exp_b) : (exp_b - exp_a);
    wire [MANT_WIDTH:0] aligned_mant_a = (exp_a > exp_b) ? mant_a : (mant_a >> exp_diff);
    wire [MANT_WIDTH:0] aligned_mant_b = (exp_b > exp_a) ? mant_b : (mant_b >> exp_diff);
    wire [EXP_WIDTH-1:0] larger_exp = (exp_a > exp_b) ? exp_a : exp_b;

    // Step 4: Significand Addition
    wire [MANT_WIDTH+1:0] mant_sum = (sign_a == sign_b) ? 
                                      (aligned_mant_a + aligned_mant_b) : 
                                      (aligned_mant_a - aligned_mant_b);

    // Step 5: Normalization
    wire [EXP_WIDTH-1:0] norm_exp;
    wire [MANT_WIDTH:0] norm_mant;
    normalize #(EXP_WIDTH, MANT_WIDTH) normalizer (
        .exp_in(larger_exp),
        .mant_in(mant_sum),
        .exp_out(norm_exp),
        .mant_out(norm_mant)
    );

    // Step 6: Rounding
    wire [EXP_WIDTH-1:0] rounded_exp;
    wire [MANT_WIDTH:0] rounded_mant;
    round #(EXP_WIDTH, MANT_WIDTH) rounder (
        .exp_in(norm_exp),
        .mant_in(norm_mant),
        .rnd_mode(rnd_mode),
        .exp_out(rounded_exp),
        .mant_out(rounded_mant)
    );

    // Step 7: Exception Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            exception_flags <= 3'b000;
        end else begin
            if (rounded_exp == {EXP_WIDTH{1'b1}}) begin
                exception_flags <= 3'b001; // Overflow
            end else if (rounded_exp == 0) begin
                exception_flags <= 3'b010; // Underflow
            end else begin
                exception_flags <= 3'b000; // No exception
            end
        end
    end

    // Step 8: Special Cases Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
        end else begin
            if (a[WIDTH-2:0] == 0 && b[WIDTH-2:0] == 0) begin
                sum <= 0; // Both inputs are zero
            end else if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
                sum <= {1'b1, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
            end else begin
                sum <= {sign_a, rounded_exp, rounded_mant[MANT_WIDTH-1:0]};
            end
        end
    end

endmodule

// Normalize Module
module normalize #(parameter EXP_WIDTH = 8, parameter MANT_WIDTH = 23) (
    input [EXP_WIDTH-1:0] exp_in,
    input [MANT_WIDTH+1:0] mant_in,
    output reg [EXP_WIDTH-1:0] exp_out,
    output reg [MANT_WIDTH:0] mant_out
);
    // Normalization logic
    always @(*) begin
        if (mant_in[MANT_WIDTH+1]) begin
            // Shift right if leading bit is 1
            mant_out = mant_in >> 1;
            exp_out = exp_in + 1;
        end else begin
            // No shift needed
            mant_out = mant_in;
            exp_out = exp_in;
        end
    end
endmodule

// Rounding Module
module round #(parameter EXP_WIDTH = 8, parameter MANT_WIDTH = 23) (
    input [EXP_WIDTH-1:0] exp_in,
    input [MANT_WIDTH:0] mant_in,
    input [2:0] rnd_mode,
    output reg [EXP_WIDTH-1:0] exp_out,
    output reg [MANT_WIDTH:0] mant_out
);
    // Rounding logic based on mode
    always @(*) begin
        case (rnd_mode)
            3'b000: begin // Round to nearest
                if (mant_in[0]) begin
                    mant_out = mant_in + 1;
                    if (mant_out[MANT_WIDTH]) begin
                        exp_out = exp_in + 1;
                        mant_out = mant_out >> 1;
                    end else begin
                        exp_out = exp_in;
                    end
                end else begin
                    mant_out = mant_in;
                    exp_out = exp_in;
                end
            end
            // Additional rounding modes can be implemented here
            default: begin
                mant_out = mant_in;
                exp_out = exp_in;
            end
        endcase
    end
endmodule