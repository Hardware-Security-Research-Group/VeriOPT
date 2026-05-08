// Step 1: Define Parameters and Signals
module floating_point_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [31:0] product,
    output reg [2:0] exception_flags
);

// Define parameters for the floating point format
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = 32;

// Step 2: Extract Exponents and Significands
reg [EXP_WIDTH-1:0] exp_a;
reg [MANT_WIDTH-1:0] mant_a;
reg [EXP_WIDTH-1:0] exp_b;
reg [MANT_WIDTH-1:0] mant_b;

always @(*) begin
    // Extract exponents and significands from input operands
    exp_a = a[30:23];
    mant_a = a[22:0];
    exp_b = b[30:23];
    mant_b = b[22:0];
end

// Step 3: Exponent Addition and Bias Adjustment
reg [EXP_WIDTH-1:0] exp_sum;
reg [EXP_WIDTH-1:0] exp_bias;
always @(*) begin
    // Add exponents and subtract bias
    exp_sum = exp_a + exp_b;
    exp_bias = exp_sum - (2**(EXP_WIDTH-1)-1);
end

// Step 4: Significand Multiplication
reg [2*MANT_WIDTH-1:0] mant_product;
always @(*) begin
    // Multiply significands
    mant_product = mant_a * mant_b;
end

// Step 5: Normalization
reg [2*MANT_WIDTH-1:0] mant_normalized;
reg [EXP_WIDTH-1:0] exp_normalized;
always @(*) begin
    // Normalize significand and adjust exponent
    if (mant_product[2*MANT_WIDTH-1]) begin
        mant_normalized = mant_product >> 1;
        exp_normalized = exp_bias + 1;
    end else begin
        mant_normalized = mant_product;
        exp_normalized = exp_bias;
    end
end

// Step 6: Rounding
reg [MANT_WIDTH-1:0] mant_rounded;
always @(*) begin
    // Apply rounding mode
    case (rnd_mode)
        3'b000: begin // Round to nearest
            if (mant_normalized[MANT_WIDTH]) begin
                mant_rounded = mant_normalized[MANT_WIDTH-1:0] + 1;
            end else begin
                mant_rounded = mant_normalized[MANT_WIDTH-1:0];
            end
        end
        3'b001: begin // Round toward zero
            mant_rounded = mant_normalized[MANT_WIDTH-1:0];
        end
        3'b010: begin // Round toward positive infinity
            if (mant_normalized[MANT_WIDTH]) begin
                mant_rounded = mant_normalized[MANT_WIDTH-1:0] + 1;
            end else begin
                mant_rounded = mant_normalized[MANT_WIDTH-1:0];
            end
        end
        3'b011: begin // Round toward negative infinity
            mant_rounded = mant_normalized[MANT_WIDTH-1:0];
        end
        default: begin
            mant_rounded = mant_normalized[MANT_WIDTH-1:0];
        end
    endcase
end

// Step 7: Exception Handling
always @(*) begin
    // Detect and signal exceptions
    if (exp_normalized == 2**(EXP_WIDTH-1)-1) begin
        exception_flags = 3'b001; // Overflow
    end else if (exp_normalized == 0) begin
        exception_flags = 3'b010; // Underflow
    end else if (a == 0 || b == 0) begin
        exception_flags = 3'b100; // Invalid operation
    end else begin
        exception_flags = 3'b000; // No exception
    end
end

// Step 8: Pipelining and Timing Optimization
// Not implemented in this example

// Step 9: Parameterization and Flexibility
// Not implemented in this example

// Step 10: Testing and Verification
// Not implemented in this example

// Assign output signals
always @(*) begin
    product = {exp_normalized, mant_rounded};
end

endmodule