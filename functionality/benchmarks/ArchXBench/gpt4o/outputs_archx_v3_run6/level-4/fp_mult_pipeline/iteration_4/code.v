`timescale 1ns/1ps

// Module for Pipelined Floating-Point Multiplier
module fp_mult_pipeline #(
    parameter LATENCY = 5
) (
    input wire clk,
    input wire rst,
    input wire [31:0] a,
    input wire [31:0] b,
    input wire valid_in,
    output reg [31:0] result,
    output reg valid_out
);

// Parameters and Constants
localparam EXP_WIDTH = 8;
localparam MANT_WIDTH = 23;
localparam TOTAL_WIDTH = 32;
localparam BIAS = 127;
localparam MAX_EXP = 255;
localparam MIN_EXP = 1;
localparam CANONICAL_NAN = {1'b0, MAX_EXP, 1'b1, {(MANT_WIDTH-1){1'b0}}};
localparam ZERO_EXP_MANT = 0;

// Stage 1: Input Unpacking
reg sign_a, sign_b;
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH:0] mant_a, mant_b; // Includes implicit leading 1

// Stage 2: Exponent Calculation Intermediate Registers
reg [EXP_WIDTH:0] intermediate_exp;

// Stage 3: Mantissa Multiplication Intermediate Registers
reg [47:0] product_mant; // 24x24 bit multiplication

// Stage 4: Normalization Intermediate Registers
reg [EXP_WIDTH-1:0] normalized_exp;
reg [MANT_WIDTH:0] normalized_mant;

// Pipeline Registers
reg [LATENCY-1:0] valid_pipeline;

// Step 1: Input Unpacking
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset logic
        sign_a <= 0;
        sign_b <= 0;
        exp_a <= 0;
        exp_b <= 0;
        mant_a <= 0;
        mant_b <= 0;
        valid_pipeline <= 0;
    end else if (valid_in) begin
        // Unpack sign, exponent, and mantissa
        sign_a <= a[31];
        exp_a <= a[30:23];
        mant_a <= {1'b1, a[22:0]}; // Add implicit 1 for normalized numbers
        sign_b <= b[31];
        exp_b <= b[30:23];
        mant_b <= {1'b1, b[22:0]}; // Add implicit 1 for normalized numbers
        valid_pipeline[0] <= 1;
    end else begin
        valid_pipeline[0] <= 0;
    end
end

// Step 2: Exponent Calculation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        intermediate_exp <= 0;
    end else if (valid_pipeline[0]) begin
        // Calculate intermediate exponent
        intermediate_exp <= exp_a + exp_b - BIAS;
    end
end

// Step 3: Mantissa Multiplication
always @(posedge clk or posedge rst) begin
    if (rst) begin
        product_mant <= 0;
    end else if (valid_pipeline[0]) begin
        // Multiply mantissas
        product_mant <= mant_a * mant_b;
    end
end

// Step 4: Normalization
always @(posedge clk or posedge rst) begin
    if (rst) begin
        normalized_exp <= 0;
        normalized_mant <= 0;
    end else if (valid_pipeline[0]) begin
        // Normalize the product
        if (product_mant[47]) begin
            normalized_mant <= product_mant[47:24];
            normalized_exp <= intermediate_exp + 1;
        end else begin
            normalized_mant <= product_mant[46:23];
            normalized_exp <= intermediate_exp;
        end
    end
end

// Step 5: Final Packing and Special Cases
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result <= 0;
        valid_out <= 0;
    end else if (valid_pipeline[LATENCY-1]) begin
        // Handle special cases and pack result
        if (exp_a == MAX_EXP || exp_b == MAX_EXP) begin
            if (a[22:0] || b[22:0]) begin
                result <= CANONICAL_NAN; // NaN handling
            end else begin
                result <= {sign_a ^ sign_b, MAX_EXP, {(MANT_WIDTH){1'b0}}}; // Infinity
            end
        end else if (normalized_exp >= MAX_EXP) begin
            result <= {sign_a ^ sign_b, MAX_EXP, {(MANT_WIDTH){1'b0}}}; // Overflow to Infinity
        end else if (normalized_exp < MIN_EXP) begin
            result <= {sign_a ^ sign_b, ZERO_EXP_MANT}; // Underflow to Zero
        end else begin
            // Correct rounding logic
            reg [MANT_WIDTH:0] rounded_mant;
            reg [EXP_WIDTH-1:0] adjusted_exp;
            if (normalized_mant[MANT_WIDTH] == 1'b1) begin
                // If the MSB is 1 after normalization, round and adjust
                rounded_mant = normalized_mant[MANT_WIDTH:1];
                adjusted_exp = normalized_exp + 1;
            end else begin
                rounded_mant = normalized_mant[MANT_WIDTH-1:0];
                adjusted_exp = normalized_exp;
            end
            result <= {sign_a ^ sign_b, adjusted_exp, rounded_mant[MANT_WIDTH-1:0]};
        end
        valid_out <= 1; // Ensure valid_out is asserted when a result is ready
    end else begin
        valid_out <= 0;
    end
end

// Pipeline Control
always @(posedge clk or posedge rst) begin
    if (rst) begin
        valid_pipeline <= 0;
    end else begin
        valid_pipeline <= {valid_pipeline[LATENCY-2:0], valid_in};
    end
end

endmodule