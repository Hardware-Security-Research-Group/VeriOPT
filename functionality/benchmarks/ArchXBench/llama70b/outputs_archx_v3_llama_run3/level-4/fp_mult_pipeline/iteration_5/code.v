// Import necessary modules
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

// Step 1: Input Unpacking and Sign Detection
// Unpack the input operands a and b into their respective sign, exponent, and mantissa components
wire sign_a, sign_b;
wire [7:0] exp_a, exp_b;
wire [22:0] mant_a, mant_b;
assign sign_a = a[31];
assign exp_a = a[30:23];
assign mant_a = a[22:0];
assign sign_b = b[31];
assign exp_b = b[30:23];
assign mant_b = b[22:0];

// Detect the sign of the result by performing an XOR operation on the sign bits of a and b
wire sign_result;
assign sign_result = sign_a ^ sign_b;

// Step 2: Exponent Calculation and Mantissa Multiplication
// Calculate the exponent of the result by adding the exponents of a and b and subtracting the bias
wire [8:0] exp_result;
assign exp_result = exp_a + exp_b - 127;

// Multiply the mantissas of a and b to produce a 48-bit product
wire [47:0] mant_product;
assign mant_product = {1'b1, mant_a} * {1'b1, mant_b};

// Step 3: Normalization and Exponent Adjustment
// Normalize the 48-bit product by shifting the bits to the left or right to obtain a 24-bit mantissa
wire [23:0] mant_normalized;
wire [8:0] exp_normalized;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_normalized <= 24'd0;
        exp_normalized <= 9'd0;
    end else begin
        // Normalize the mantissa
        if (mant_product[47]) begin
            mant_normalized <= mant_product[46:23];
            exp_normalized <= exp_result + 1;
        end else begin
            mant_normalized <= mant_product[45:22];
            exp_normalized <= exp_result;
        end
    end
end

// Step 4: Rounding and Overflow/Underflow Detection
// Round the result to the nearest even value using the round-to-nearest-even mode
wire [23:0] mant_rounded;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_rounded <= 24'd0;
    end else begin
        // Round the mantissa
        if (mant_normalized[0] == 1'b1 && mant_normalized[1] == 1'b0) begin
            mant_rounded <= mant_normalized + 1;
        end else begin
            mant_rounded <= mant_normalized;
        end
    end
end

// Detect overflow and underflow cases and handle them accordingly
wire overflow, underflow;
assign overflow = exp_normalized > 255;
assign underflow = exp_normalized < 1;

// Step 5: Packing and Special Case Handling
// Pack the result into the IEEE-754 format by combining the sign, exponent, and mantissa
wire [31:0] result_packed;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_packed <= 32'd0;
    end else begin
        // Handle special cases
        if (exp_a == 8'd255 && mant_a == 23'd0) begin
            // a is infinity
            result_packed <= {sign_a, 8'd255, 23'd0};
        end else if (exp_b == 8'd255 && mant_b == 23'd0) begin
            // b is infinity
            result_packed <= {sign_result, 8'd255, 23'd0};
        end else if (exp_a == 8'd255 && mant_a != 23'd0) begin
            // a is NaN
            result_packed <= {sign_a, 8'd255, 23'd1}; // Fix: Handle NaN case
        end else if (exp_b == 8'd255 && mant_b != 23'd0) begin
            // b is NaN
            result_packed <= {sign_result, 8'd255, 23'd1}; // Fix: Handle NaN case
        end else if (exp_normalized > 255) begin
            // Overflow
            result_packed <= {sign_result, 8'd255, 23'd0};
        end else if (exp_normalized < 1) begin
            // Underflow
            result_packed <= {sign_result, 8'd0, 23'd0};
        end else if (exp_a == 8'd0 && mant_a == 23'd0) begin
            // a is zero
            result_packed <= {sign_a, 8'd0, 23'd0};
        end else if (exp_b == 8'd0 && mant_b == 23'd0) begin
            // b is zero
            result_packed <= {sign_result, 8'd0, 23'd0};
        end else if (exp_a == 8'd0 && mant_a != 23'd0) begin
            // a is subnormal
            result_packed <= {sign_a, 8'd1, mant_a}; // Fix: Handle subnormal case
        end else if (exp_b == 8'd0 && mant_b != 23'd0) begin
            // b is subnormal
            result_packed <= {sign_result, 8'd1, mant_b}; // Fix: Handle subnormal case
        end else begin
            // Normal case
            result_packed <= {sign_result, exp_normalized[7:0], mant_rounded};
        end
    end
end

// Step 6: Pipeline Implementation
// Implement the pipelined architecture with the specified number of stages (LATENCY = 5)
reg [31:0] stage1, stage2, stage3, stage4, stage5; // Fix: Changed to 32-bit registers
reg valid_stage1, valid_stage2, valid_stage3, valid_stage4, valid_stage5;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        stage1 <= 32'd0; // Fix: Initialize with 32-bit value
        stage2 <= 32'd0; // Fix: Initialize with 32-bit value
        stage3 <= 32'd0; // Fix: Initialize with 32-bit value
        stage4 <= 32'd0; // Fix: Initialize with 32-bit value
        stage5 <= 32'd0; // Fix: Initialize with 32-bit value
        valid_stage1 <= 1'b0;
        valid_stage2 <= 1'b0;
        valid_stage3 <= 1'b0;
        valid_stage4 <= 1'b0;
        valid_stage5 <= 1'b0;
    end else begin
        // Pipeline stages
        stage1 <= {sign_a, exp_a, 24'd0}; // Fix: Assign 32-bit value
        valid_stage1 <= valid_in;
        stage2 <= {sign_b, exp_b, 24'd0}; // Fix: Assign 32-bit value
        valid_stage2 <= valid_stage1;
        stage3 <= {8'd0, exp_result, mant_product[23:0]}; // Fix: Assign 32-bit value
        valid_stage3 <= valid_stage2;
        stage4 <= {8'd0, exp_normalized, mant_normalized}; // Fix: Assign 32-bit value
        valid_stage4 <= valid_stage3;
        stage5 <= result_packed; // Fix: Assign 32-bit value
        valid_stage5 <= valid_stage4;
    end
end

// Output the result and valid signal
assign result <= {stage5[31:24], stage5[23:0]}; 
assign valid_out <= valid_stage5;

endmodule