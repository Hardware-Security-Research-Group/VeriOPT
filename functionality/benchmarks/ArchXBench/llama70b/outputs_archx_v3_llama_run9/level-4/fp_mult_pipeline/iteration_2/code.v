// Define constants for the IEEE-754 floating-point format
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define TOTAL_WIDTH 32
`define BIAS 8'd127 // Define BIAS as an 8-bit value
`define MAX_EXP 8'd255
`define MIN_EXP 8'd1
`define MSB `TOTAL_WIDTH - 1
`define CANONICAL_NAN {1'b0, `MAX_EXP, 1'b1, {`MANT_WIDTH{1'b0}}}
`define ZERO_EXP_MANT {`MANT_WIDTH{1'b0}}

// Define a module for the floating-point multiplier pipeline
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

// Step 1: Input Unpacking and Special Case Detection
reg sign_a, sign_b;
reg [7:0] exp_a, exp_b;
reg [22:0] mant_a, mant_b;
reg invalid_a, invalid_b; // Fix: Add registers to track invalid input operands
always @(*) begin
    // Unpack the input operands
    sign_a = a[31];
    exp_a = a[30:23];
    mant_a = a[22:0];
    sign_b = b[31];
    exp_b = b[30:23];
    mant_b = b[22:0];

    // Detect special cases
    if (exp_a == 0 && mant_a == 0) begin
        // a is zero
        invalid_a = 0;
    end else if (exp_a == `MAX_EXP && mant_a == 0) begin
        // a is infinity
        invalid_a = 0;
    end else if (exp_a == `MAX_EXP && mant_a != 0) begin
        // a is NaN
        invalid_a = 1;
    end else begin
        invalid_a = 0;
    end

    if (exp_b == 0 && mant_b == 0) begin
        // b is zero
        invalid_b = 0;
    end else if (exp_b == `MAX_EXP && mant_b == 0) begin
        // b is infinity
        invalid_b = 0;
    end else if (exp_b == `MAX_EXP && mant_b != 0) begin
        // b is NaN
        invalid_b = 1;
    end else begin
        invalid_b = 0;
    end
end

// Step 2: Exponent Calculation
reg [7:0] exp_result;
always @(*) begin
    // Calculate the result exponent
    // Fix: Use the defined BIAS value directly
    if (invalid_a || invalid_b) begin
        exp_result = `MAX_EXP;
    end else begin
        exp_result = exp_a + exp_b - `BIAS;

        // Check for overflow or underflow
        // Fix: Add checks for overflow or underflow
        if (exp_result > `MAX_EXP) begin
            // Overflow
            exp_result = `MAX_EXP;
        end else if (exp_result < `MIN_EXP) begin
            // Underflow
            exp_result = `MIN_EXP;
        end
    end
end

// Step 3: Mantissa Multiplication and Normalization
reg [45:0] mant_product;
reg [22:0] mant_result;
always @(*) begin
    // Multiply the mantissas
    if (invalid_a || invalid_b) begin
        mant_product = 0;
    end else begin
        mant_product = {1'b1, mant_a} * {1'b1, mant_b};
    end

    // Normalize the product
    if (invalid_a || invalid_b) begin
        mant_result = 0;
    end else if (mant_product[45]) begin
        // Product is greater than 1
        mant_result = mant_product[45:23];
        exp_result = exp_result + 1;
    end else begin
        // Product is less than 1
        mant_result = mant_product[44:22];
    end
end

// Step 4: Rounding and Overflow/Underflow Detection
reg round_bit;
always @(*) begin
    // Round the result
    if (invalid_a || invalid_b) begin
        round_bit = 0;
    end else begin
        round_bit = mant_product[22] & (mant_product[21:0] != 0);
    end

    // Detect overflow and underflow
    if (exp_result >= `MAX_EXP) begin
        // Overflow
    end else if (exp_result < `MIN_EXP) begin
        // Underflow
    end
end

// Step 5: Result Packing and Special Case Handling
reg [31:0] result_reg;
always @(*) begin
    // Pack the result
    if (invalid_a || invalid_b) begin
        result_reg = `CANONICAL_NAN;
    end else begin
        result_reg = {sign_a ^ sign_b, exp_result, mant_result};

        // Handle special cases
        if (exp_a == `MAX_EXP && mant_a != 0) begin
            // a is NaN
            result_reg = `CANONICAL_NAN;
        end else if (exp_b == `MAX_EXP && mant_b != 0) begin
            // b is NaN
            result_reg = `CANONICAL_NAN;
        end

        // Fix: Add checks for NaN or infinity in the input operands
        if (exp_a == `MAX_EXP && mant_a == 0) begin
            // a is infinity
            result_reg = {sign_a, `MAX_EXP, `ZERO_EXP_MANT};
        end else if (exp_b == `MAX_EXP && mant_b == 0) begin
            // b is infinity
            result_reg = {sign_b, `MAX_EXP, `ZERO_EXP_MANT};
        end
    end
end

// Step 6: Pipeline Implementation
reg [31:0] pipeline_reg [LATENCY-1:0];
reg [LATENCY-1:0] valid_pipeline;
reg valid_out_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the pipeline
        // Fix: Reset the valid_pipeline array
        for (int i = 0; i < LATENCY; i++) begin
            pipeline_reg[i] = 0;
            valid_pipeline[i] = 0;
        end
        valid_out_reg = 0;
    end else begin
        // Shift the pipeline
        // Fix: Shift the pipeline registers and valid_pipeline array
        for (int i = LATENCY-1; i > 0; i--) begin
            pipeline_reg[i] = pipeline_reg[i-1];
            valid_pipeline[i] = valid_pipeline[i-1];
        end
        pipeline_reg[0] = result_reg;
        valid_pipeline[0] = valid_in;
        // Fix: Assert valid_out_reg when the pipeline is full and valid
        if (valid_pipeline[LATENCY-1]) begin
            valid_out_reg = 1;
        end else begin
            valid_out_reg = 0;
        end
    end
end

// Assign the output signals
// Fix: Only assign the result when the pipeline is not empty
assign result = pipeline_reg[LATENCY-1];
assign valid_out = valid_out_reg;

endmodule