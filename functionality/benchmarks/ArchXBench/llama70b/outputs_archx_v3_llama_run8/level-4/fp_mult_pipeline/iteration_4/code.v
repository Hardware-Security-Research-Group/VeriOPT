// Step 1: Define constants and parameters
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS 127 // Define BIAS as a 32-bit constant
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
reg [7:0] exp_a, exp_b;
reg [22:0] mant_a, mant_b;
reg sign_a, sign_b;
reg [47:0] product;
reg [23:0] mant_result;
reg [7:0] exp_result;

// Step 4: Implement input unpacking and sign calculation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset pipeline stages
        state <= 2'd0;
        valid_out_reg <= 1'b0;
    end else begin
        // Input unpacking and sign calculation
        if (state == 2'd0 && valid_in) begin
            a_reg <= a;
            b_reg <= b;
            exp_a <= a[30:23];
            exp_b <= b[30:23];
            mant_a <= a[22:0];
            mant_b <= b[22:0];
            sign_a <= a[31];
            sign_b <= b[31];
            // Fix: Handle NaN
            if (a[30:23] == 8'd255 && a[22:0] != 0) begin
                result_reg <= `CANONICAL_NAN;
            end else if (b[30:23] == 8'd255 && b[22:0] != 0) begin
                result_reg <= `CANONICAL_NAN;
            end else begin
                state <= 2'd1;
            end
        end
    end
end

// Step 5: Implement mantissa multiplication and exponent calculation
always @(posedge clk) begin
    if (state == 2'd1) begin
        // Mantissa multiplication
        product <= {1'b1, mant_a} * {1'b1, mant_b};
        // Exponent calculation
        // Fix: Handle subnormal
        if (exp_a == 8'd0) begin
            exp_result <= exp_b - 8'd127;
        end else if (exp_b == 8'd0) begin
            exp_result <= exp_a - 8'd127;
        end else begin
            exp_result <= exp_a + exp_b - 8'd127;
        end
        state <= 2'd2;
    end
end

// Step 6: Implement normalization
always @(posedge clk) begin
    if (state == 2'd2) begin
        // Normalization
        if (product[47]) begin
            mant_result <= product[46:23];
            exp_result <= exp_result + 1;
        end else if (product[46:23] == 0) begin
            // Fix: Handle denormalization
            mant_result <= product[45:22];
            exp_result <= exp_result;
        end else begin
            mant_result <= product[45:22];
            exp_result <= exp_result;
        end
        state <= 2'd3;
    end
end

// Step 7: Implement rounding and overflow/underflow detection
always @(posedge clk) begin
    if (state == 2'd3) begin
        // Rounding
        if (mant_result[23]) begin
            mant_result <= mant_result + 1;
        end
        // Overflow/underflow detection
        if (exp_result > `MAX_EXP) begin
            // Fix: Handle overflow
            exp_result <= `MAX_EXP;
            mant_result <= {23{1'b0}};
        end else if (exp_result < `MIN_EXP) begin
            // Fix: Handle underflow
            exp_result <= `MIN_EXP;
            mant_result <= {23{1'b0}};
        end
        state <= 2'd4;
    end
end

// Step 8: Implement result packing and special case handling
always @(posedge clk) begin
    if (state == 2'd4) begin
        // Result packing
        // Fix: Handle infinity
        if (exp_result == `MAX_EXP && mant_result == 0) begin
            result_reg <= {sign_a ^ sign_b, `MAX_EXP, {23{1'b0}}};
        end else if (exp_result == `MIN_EXP && mant_result == 0) begin
            // Fix: Handle zero
            result_reg <= {sign_a ^ sign_b, `MIN_EXP, {23{1'b0}}};
        end else if (exp_a == 8'd255 && exp_b == 8'd255 && a[22:0] != 0 && b[22:0] != 0) begin
            // Fix: Handle NaN
            result_reg <= `CANONICAL_NAN;
        end else begin
            result_reg <= {sign_a ^ sign_b, exp_result, mant_result[22:0]};
        end
        valid_out_reg <= 1'b1;
        state <= 2'd0;
    end
end

// Step 9: Assign outputs
assign result = result_reg;
assign valid_out = valid_out_reg;

endmodule