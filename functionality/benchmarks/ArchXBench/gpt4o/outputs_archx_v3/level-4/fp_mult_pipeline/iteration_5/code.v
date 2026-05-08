// Define constants
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS 8'd127 // Define BIAS as an 8-bit value
`define MAX_EXP (1 << `EXP_WIDTH) - 1
`define MIN_EXP 1
`define MSB `TOTAL_WIDTH - 1
`define CANONICAL_NAN {1'b0, `MAX_EXP, 1'b1, {23{1'b0}}}
`define ZERO_EXP_MANT {1'b0, {`EXP_WIDTH{1'b0}}, {`MANT_WIDTH{1'b0}}}

// Define a module for the pipelined floating-point multiplier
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

// Step 1: Input Unpacking and Special Detection
reg [31:0] a_reg, b_reg;
reg sign_a, sign_b;
reg [7:0] exp_a, exp_b;
reg [22:0] mant_a, mant_b;
reg a_zero, b_zero;
reg a_inf, b_inf;
reg a_nan, b_nan;

always @(posedge clk) begin
    // Step 1a: Unpack input operands
    if (rst) begin
        a_reg <= 32'd0;
        b_reg <= 32'd0;
    end else if (valid_in) begin
        a_reg <= a;
        b_reg <= b;
    end
    // Step 1b: Extract sign bits
    sign_a <= a_reg[31];
    sign_b <= b_reg[31];
    // Step 1c: Extract exponents and mantissas
    exp_a <= a_reg[30:23];
    exp_b <= b_reg[30:23];
    mant_a <= a_reg[22:0];
    mant_b <= b_reg[22:0];
    // Step 1d: Detect special cases
    a_zero <= (a_reg == 32'd0);
    b_zero <= (b_reg == 32'd0);
    a_inf <= (exp_a == 8'd255) && (mant_a == 23'd0);
    b_inf <= (exp_b == 8'd255) && (mant_b == 23'd0);
    a_nan <= (exp_a == 8'd255) && (mant_a != 23'd0);
    b_nan <= (exp_b == 8'd255) && (mant_b != 23'd0);
end

// Step 2: Exponent Calculation
reg [7:0] exp_result;
reg [47:0] mant_result;

always @(posedge clk) begin
    // Step 2a: Calculate result exponent
    if (rst) begin
        exp_result <= 8'd0;
    end else if (valid_in) begin
        // Fix: Calculate exponent result with correct operator precedence
        // Fix: Use parentheses for correct operator precedence and cast to 8-bit value
        if (a_zero || b_zero) begin
            exp_result <= 8'd0;
        end else if (a_inf || b_inf) begin
            exp_result <= 8'd255;
        end else if (a_nan || b_nan) begin
            exp_result <= 8'd255;
        end else begin
            exp_result <= 8'd((exp_a + exp_b) - `BIAS);
        end
    end
    // Step 2b: Multiply mantissas
    if (rst) begin
        mant_result <= 48'd0;
    end else if (valid_in) begin
        mant_result <= {1'b1, mant_a} * {1'b1, mant_b};
    end
end

// Step 3: Normalization
reg [47:0] mant_result_norm;
reg [7:0] exp_result_norm;

always @(posedge clk) begin
    // Step 3a: Normalize result mantissa
    if (rst) begin
        mant_result_norm <= 48'd0;
    end else if (valid_in) begin
        if (mant_result[47]) begin
            mant_result_norm <= mant_result >> 1;
            exp_result_norm <= exp_result + 1;
        end else begin
            mant_result_norm <= mant_result;
            exp_result_norm <= exp_result;
        end
    end
end

// Step 4: Rounding and Overflow/Underflow Detection
reg [23:0] mant_result_round;
reg [7:0] exp_result_round;
reg overflow, underflow;

always @(posedge clk) begin
    // Step 4a: Round result mantissa
    if (rst) begin
        mant_result_round <= 24'd0;
    end else if (valid_in) begin
        mant_result_round <= mant_result_norm[23:0] + 1'b1;
    end
    // Step 4b: Detect overflow and underflow
    if (rst) begin
        overflow <= 1'b0;
        underflow <= 1'b0;
    end else if (valid_in) begin
        overflow <= (exp_result_norm == 8'd255);
        underflow <= (exp_result_norm == 8'd0);
    end
end

// Step 5: Special Case Handling and Result Packing
reg [31:0] result_reg;

always @(posedge clk) begin
    // Step 5a: Handle special cases
    if (rst) begin
        result_reg <= 32'd0;
    end else if (valid_in) begin
        if (a_nan || b_nan) begin
            // Fix: Handle NaN cases
            result_reg <= `CANONICAL_NAN;
        end else if (a_inf || b_inf) begin
            // Fix: Handle infinity cases
            result_reg <= {sign_a ^ sign_b, 8'd255, 23'd0};
        end else if (a_zero || b_zero) begin
            // Fix: Handle zero cases
            result_reg <= {sign_a ^ sign_b, 8'd0, 23'd0};
        end else if (overflow) begin
            // Fix: Handle overflow cases
            result_reg <= {sign_a ^ sign_b, 8'd255, 23'd0};
        end else if (underflow) begin
            // Fix: Handle underflow cases
            result_reg <= {sign_a ^ sign_b, 8'd0, 23'd0};
        end else begin
            // Fix: Handle normal cases
            result_reg <= {sign_a ^ sign_b, exp_result_round, mant_result_round[22:0]};
        end
    end
end

// Step 6: Pipeline Implementation
reg [31:0] pipeline_reg [LATENCY-1:0];

always @(posedge clk) begin
    // Step 6a: Fill pipeline
    if (rst) begin
        for (int i = 0; i < LATENCY; i++) begin
            pipeline_reg[i] <= 32'd0;
        end
    end else if (valid_in) begin
        for (int i = LATENCY-1; i > 0; i--) begin
            pipeline_reg[i] <= pipeline_reg[i-1];
        end
        pipeline_reg[0] <= result_reg;
    end
end

// Step 7: Reset and Valid Signal Handling
reg valid_out_reg;

always @(posedge clk) begin
    // Step 7a: Handle reset
    if (rst) begin
        valid_out_reg <= 1'b0;
    end else if (valid_in) begin
        valid_out_reg <= 1'b1;
    end
end

// Output assignments
assign result = pipeline_reg[LATENCY-1];
assign valid_out = valid_out_reg;

endmodule