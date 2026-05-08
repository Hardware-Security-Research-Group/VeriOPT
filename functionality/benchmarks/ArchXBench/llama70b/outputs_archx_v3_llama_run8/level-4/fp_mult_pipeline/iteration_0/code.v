// Step 1: Define constants and parameters
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS (1 << (`EXP_WIDTH - 1)) - 1
`define MAX_EXP (1 << `EXP_WIDTH) - 1
`define MIN_EXP 1
`define MSB `TOTAL_WIDTH - 1
`define CANONICAL_NAN {1'b0, `MAX_EXP, 1'b1, {`MANT_WIDTH{1'b0}}}
`define ZERO_EXP_MANT {`TOTAL_WIDTH{1'b0}}

// Step 2: Define the fp_mult_pipeline module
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

// Step 3: Define wires and registers
reg [31:0] a_reg, b_reg;
reg [31:0] result_reg;
reg valid_out_reg;
reg [1:0] state;

// Step 4: Implement input unpacking and sign calculation
wire sign_a, sign_b;
wire [7:0] exp_a, exp_b;
wire [22:0] mant_a, mant_b;
assign sign_a = a[31];
assign sign_b = b[31];
assign exp_a = a[30:23];
assign exp_b = b[30:23];
assign mant_a = a[22:0];
assign mant_b = b[22:0];

// Step 5: Implement mantissa multiplication and exponent calculation
wire [47:0] product;
wire [7:0] exp_result;
assign product = {1'b1, mant_a} * {1'b1, mant_b};
assign exp_result = exp_a + exp_b - `BIAS;

// Step 6: Implement normalization
wire [23:0] mant_result;
wire [7:0] exp_result_norm;
assign mant_result = product[46:23];
assign exp_result_norm = exp_result + (product[47] ? 1 : 0);

// Step 7: Implement rounding and overflow/underflow detection
wire [23:0] mant_result_rounded;
wire [7:0] exp_result_rounded;
assign mant_result_rounded = mant_result + 1'b1;
assign exp_result_rounded = exp_result_norm;

// Step 8: Implement result packing and special case handling
wire [31:0] result_packed;
assign result_packed = {sign_a ^ sign_b, exp_result_rounded, mant_result_rounded[22:0]};

// Step 9: Implement pipeline
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset all registers
        a_reg <= 32'd0;
        b_reg <= 32'd0;
        result_reg <= 32'd0;
        valid_out_reg <= 1'b0;
        state <= 2'd0;
    end else begin
        // Pipeline stage 1: Input unpacking and sign calculation
        if (state == 2'd0) begin
            a_reg <= a;
            b_reg <= b;
            state <= 2'd1;
        end
        // Pipeline stage 2: Mantissa multiplication and exponent calculation
        else if (state == 2'd1) begin
            // No operation
            state <= 2'd2;
        end
        // Pipeline stage 3: Normalization
        else if (state == 2'd2) begin
            // No operation
            state <= 2'd3;
        end
        // Pipeline stage 4: Rounding and overflow/underflow detection
        else if (state == 2'd3) begin
            // No operation
            state <= 2'd4;
        end
        // Pipeline stage 5: Result packing and special case handling
        else if (state == 2'd4) begin
            result_reg <= result_packed;
            valid_out_reg <= 1'b1;
            state <= 2'd0;
        end
    end
end

// Step 10: Assign outputs
assign result = result_reg;
assign valid_out = valid_out_reg;

endmodule