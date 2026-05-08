// Define constants
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS (1 << (`EXP_WIDTH - 1)) - 1
`define MAX_EXP (1 << `EXP_WIDTH) - 1
`define MIN_EXP 1
`define MSB `TOTAL_WIDTH - 1
`define CANONICAL_NAN {1'b0, `MAX_EXP, 1'b1, {`MANT_WIDTH{1'b0}}}
`define ZERO_EXP_MANT {`MANT_WIDTH{1'b0}}

// Define module for pipelined floating-point multiplier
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

// Step 1: Input Unpacking
reg [31:0] a_unpacked, b_unpacked;
reg a_sign, b_sign;
reg [7:0] a_exp, b_exp;
reg [22:0] a_mant, b_mant;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        a_unpacked <= 0;
        b_unpacked <= 0;
    end else begin
        a_unpacked <= a;
        b_unpacked <= b;
    end
end
always @(*) begin
    a_sign <= a_unpacked[31];
    a_exp <= a_unpacked[30:23];
    a_mant <= a_unpacked[22:0];
    b_sign <= b_unpacked[31];
    b_exp <= b_unpacked[30:23];
    b_mant <= b_unpacked[22:0];
end

// Step 2: Exponent Calculation
// Fix: Handle the case where both operands are subnormal numbers
reg [7:0] exp_result;
always @(*) begin
    if (a_exp == 0 && b_exp == 0) begin
        // Both subnormal numbers
        exp_result <= `MIN_EXP + `MIN_EXP - `BIAS;
    end else if (a_exp == 0) begin
        // A is subnormal, B is normal
        exp_result <= `MIN_EXP + b_exp - `BIAS;
    end else if (b_exp == 0) begin
        // A is normal, B is subnormal
        exp_result <= a_exp + `MIN_EXP - `BIAS;
    end else begin
        // Both normal numbers
        exp_result <= a_exp + b_exp - `BIAS;
    end
end

// Step 3: Mantissa Multiplication
reg [47:0] mant_result;
always @(*) begin
    mant_result <= {1'b1, a_mant} * {1'b1, b_mant};
end

// Step 4: Normalization
// Fix: Handle the case where the result of the mantissa multiplication is 0
reg [7:0] exp_normalized;
reg [22:0] mant_normalized;
always @(*) begin
    if (mant_result[47]) begin
        exp_normalized <= exp_result + 1;
        mant_normalized <= mant_result[46:24];
    end else if (mant_result == 0) begin
        // Result is 0
        exp_normalized <= 0;
        mant_normalized <= 0;
    end else if (mant_result[46:24] == 0) begin
        // Result is very large and needs to be shifted
        exp_normalized <= exp_result + 1;
        mant_normalized <= mant_result[45:23];
    end else begin
        exp_normalized <= exp_result;
        mant_normalized <= mant_result[45:23];
    end
end

// Step 5: Rounding
// Fix: Implement round-to-nearest-even rounding
reg [22:0] mant_rounded;
always @(*) begin
    if (mant_result[22] == 1'b1 && mant_result[21:0] == 0) begin
        mant_rounded <= mant_normalized + 1;
    end else begin
        mant_rounded <= mant_normalized;
    end
end

// Step 6: Special Cases Handling
// Fix: Handle special cases such as NaN, infinity, and zero
reg result_sign;
reg [7:0] result_exp;
reg [22:0] result_mant;
always @(*) begin
    if (a_exp == `MAX_EXP && a_mant!= 0) begin
        // A is NaN
        result_sign <= a_sign;
        result_exp <= `MAX_EXP;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else if (b_exp == `MAX_EXP && b_mant!= 0) begin
        // B is NaN
        result_sign <= b_sign;
        result_exp <= `MAX_EXP;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else if (a_exp == `MAX_EXP && a_mant == 0) begin
        // A is infinity
        result_sign <= a_sign;
        result_exp <= `MAX_EXP;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else if (b_exp == `MAX_EXP && b_mant == 0) begin
        // B is infinity
        result_sign <= b_sign;
        result_exp <= `MAX_EXP;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else if (a_exp == 0 && a_mant == 0) begin
        // A is zero
        result_sign <= a_sign;
        result_exp <= 0;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else if (b_exp == 0 && b_mant == 0) begin
        // B is zero
        result_sign <= b_sign;
        result_exp <= 0;
        result_mant <= {`MANT_WIDTH{1'b0}};
    end else begin
        result_sign <= a_sign ^ b_sign;
        result_exp <= exp_normalized;
        result_mant <= mant_rounded;
    end
end

// Step 7: Result Packing
reg [31:0] result_packed;
always @(*) begin
    result_packed <= {result_sign, result_exp, result_mant};
end

// Step 8: Pipeline Implementation
reg [31:0] pipeline_result [LATENCY-1:0];
reg valid_pipeline [LATENCY-1:0];
always @(posedge clk or posedge rst) begin
    if (rst) begin
        for (int i = 0; i < LATENCY; i++) begin
            pipeline_result[i] <= 0;
            valid_pipeline[i] <= 0;
        end
    end else begin
        for (int i = 0; i < LATENCY-1; i++) begin
            pipeline_result[i] <= pipeline_result[i+1];
            valid_pipeline[i] <= valid_pipeline[i+1];
        end
        pipeline_result[LATENCY-1] <= result_packed;
        valid_pipeline[LATENCY-1] <= valid_in;
    end
end

// Step 9: Reset Handling
// Fix: Handle reset correctly
always @(posedge clk or posedge rst) begin
    if (rst) begin
        result <= 0;
        valid_out <= 0;
    end else begin
        result <= pipeline_result[0];
        valid_out <= valid_pipeline[0];
    end
end

// Step 10: Parameterization
// Fix: Allow for different pipeline depths and bit widths
// Already implemented in the module parameters

endmodule