// Step 1: Define Parameters and Module Declaration
module floating_point_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [31:0] product,
    output reg [2:0] exception_flags
);

// Define the parameters
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter RND_MODE_WIDTH = 3;

// Step 2: Extract Exponent and Significand from Input Operands
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH-1:0] mant_a, mant_b;
reg sign_a, sign_b;

always @(a or b) begin
    // Extract the exponent and significand from the input operands a and b
    exp_a = a[30:23];
    mant_a = a[22:0];
    sign_a = a[31];
    exp_b = b[30:23];
    mant_b = b[22:0];
    sign_b = b[31];
end

// Step 3: Handle Special Cases (Zeros, Infinities, NaNs)
reg zero_a, zero_b, inf_a, inf_b, nan_a, nan_b;
always @(a or b) begin
    // Check for special cases: zeros, infinities, NaNs
    zero_a = (a == 32'd0);
    zero_b = (b == 32'd0);
    inf_a = (exp_a == 8'd255 && mant_a == 23'd0);
    inf_b = (exp_b == 8'd255 && mant_b == 23'd0);
    nan_a = (exp_a == 8'd255 && mant_a != 23'd0);
    nan_b = (exp_b == 8'd255 && mant_b != 23'd0);
end

// Step 4: Exponent Addition and Bias Adjustment
reg [EXP_WIDTH-1:0] exp_sum;
always @(exp_a or exp_b) begin
    // Add the exponents of the two operands
    exp_sum = exp_a + exp_b;
    // Subtract the bias to adjust the result
    exp_sum = exp_sum - 8'd127;
end

// Step 5: Significand Multiplication
reg [MANT_WIDTH*2-1:0] mant_product;
always @(mant_a or mant_b) begin
    // Multiply the significands (mantissas) of the operands
    mant_product = mant_a * mant_b;
end

// Step 6: Normalization
reg [MANT_WIDTH-1:0] mant_normalized;
reg [EXP_WIDTH-1:0] exp_normalized;
always @(mant_product or exp_sum) begin
    // Shift the result as required to normalize it
    mant_normalized = mant_product[MANT_WIDTH*2-1:MANT_WIDTH];
    // Adjust the exponent accordingly
    exp_normalized = exp_sum + 1'd1;
end

// Step 7: Rounding
reg [MANT_WIDTH-1:0] mant_rounded;
always @(mant_normalized or rnd_mode) begin
    // Apply the selected rounding mode to the result
    case (rnd_mode)
        3'd0: // Round to nearest
            mant_rounded = mant_normalized + (mant_product[MANT_WIDTH-1] ? 1'd1 : 1'd0);
        3'd1: // Round toward zero
            mant_rounded = mant_normalized;
        3'd2: // Round toward positive infinity
            mant_rounded = mant_normalized + 1'd1;
        3'd3: // Round toward negative infinity
            mant_rounded = mant_normalized;
        default:
            mant_rounded = mant_normalized;
    endcase
end

// Step 8: Exception Handling
reg overflow, underflow, invalid;
always @(exp_normalized or mant_rounded) begin
    // Detect and signal overflow, underflow, invalid operations, and any other specified conditions
    overflow = (exp_normalized == 8'd255);
    underflow = (exp_normalized == 8'd0);
    invalid = (nan_a || nan_b);
end

// Step 9: Pipelining (Optional)
// Not implemented in this example

// Step 10: Output Generation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the output registers
        product <= 32'd0;
        exception_flags <= 3'd0;
    end else begin
        // Generate the final product and exception_flags
        product <= {sign_a ^ sign_b, exp_normalized, mant_rounded};
        exception_flags <= {overflow, underflow, invalid};
    end
end

endmodule