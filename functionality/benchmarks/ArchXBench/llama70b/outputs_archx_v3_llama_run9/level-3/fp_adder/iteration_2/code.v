// Step 1: Define Parameters and Signals
// Define parameters for exponent width, mantissa width, and overall width
// Fix: Define WIDTH parameter with a default value
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = WIDTH - EXP_WIDTH - 1;

// Module for floating point adder
module floating_point_adder #(
    parameter WIDTH = 32 // Fix: Define WIDTH parameter
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Step 2: Separate Sign, Exponent, and Mantissa
// Separate sign, exponent, and mantissa of input floating point numbers a and b
reg sign_a, sign_b;
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH-1:0] mant_a, mant_b;

always @(*) begin
    // Extract sign, exponent, and mantissa of a and b
    sign_a = a[WIDTH-1];
    exp_a = a[WIDTH-2:WIDTH-EXP_WIDTH-1];
    mant_a = a[WIDTH-EXP_WIDTH-2:0];

    sign_b = b[WIDTH-1];
    exp_b = b[WIDTH-2:WIDTH-EXP_WIDTH-1];
    mant_b = b[WIDTH-EXP_WIDTH-2:0];
end

// Step 3: Exponent Alignment
// Align exponents and shift mantissas accordingly
reg [MANT_WIDTH-1:0] aligned_mant_a, aligned_mant_b;
reg [EXP_WIDTH-1:0] aligned_exp_a, aligned_exp_b;

always @(*) begin
    // Check if exponents are equal
    if (exp_a == exp_b) begin
        // If exponents are equal, do not shift mantissas
        aligned_exp_a = exp_a;
        aligned_mant_a = mant_a;
        aligned_exp_b = exp_b;
        aligned_mant_b = mant_b;
    end else if (exp_a > exp_b) begin
        // If exp_a is greater than exp_b, shift mant_b to the right
        aligned_exp_a = exp_a;
        aligned_mant_a = mant_a;
        aligned_exp_b = exp_b;
        aligned_mant_b = mant_b >> (exp_a - exp_b);
    end else begin
        // If exp_b is greater than exp_a, shift mant_a to the right
        aligned_exp_a = exp_b;
        aligned_mant_a = mant_a >> (exp_b - exp_a);
        aligned_exp_b = exp_b;
        aligned_mant_b = mant_b;
    end
end

// Step 4: Mantissa Addition
// Add aligned mantissas
reg [MANT_WIDTH-1:0] sum_mant;
reg carry;

always @(*) begin
    // Add aligned mantissas
    sum_mant = aligned_mant_a + aligned_mant_b;
    // Check if sum exceeds maximum value that can be represented by mantissa width
    if (sum_mant >= (1 << MANT_WIDTH)) begin
        // If sum exceeds maximum value, set carry and reduce sum
        carry = 1'b1;
        sum_mant = sum_mant[MANT_WIDTH-1:0];
    end else begin
        carry = 1'b0;
    end
end

// Step 5: Normalization
// Normalize the result
reg [MANT_WIDTH-1:0] norm_mant;
reg [EXP_WIDTH-1:0] norm_exp;

always @(*) begin
    // Normalize the result
    if (carry) begin
        // If there is a carry, shift sum to the right and increment exponent
        norm_mant = {1'b1, sum_mant[MANT_WIDTH-2:0]};
        norm_exp = aligned_exp_a + 1;
    end else begin
        // If there is no carry, do not shift sum and do not increment exponent
        norm_mant = {1'b0, sum_mant};
        norm_exp = aligned_exp_a;
    end
    // Check if normalized mantissa is zero
    if (norm_mant == 0) begin
        // If normalized mantissa is zero, set exponent to zero
        norm_exp = 0;
    end
end

// Step 6: Rounding
// Apply rounding mode
reg [MANT_WIDTH-1:0] rounded_mant;

always @(*) begin
    // Apply rounding mode
    case (rnd_mode)
        3'b000: // Round to nearest
            if (sum_mant[MANT_WIDTH-1]) begin
                rounded_mant = norm_mant + 1;
            end else begin
                rounded_mant = norm_mant;
            end
        3'b001: // Round toward zero
            rounded_mant = norm_mant;
        3'b010: // Round toward positive infinity
            if (sign_a == 1'b0) begin
                rounded_mant = norm_mant + 1;
            end else begin
                rounded_mant = norm_mant;
            end
        3'b011: // Round toward negative infinity
            if (sign_a == 1'b1) begin
                rounded_mant = norm_mant + 1;
            end else begin
                rounded_mant = norm_mant;
            end
        default: // Round to nearest
            if (sum_mant[MANT_WIDTH-1]) begin
                rounded_mant = norm_mant + 1;
            end else begin
                rounded_mant = norm_mant;
            end
    endcase
end

// Step 7: Exception Handling
// Check for exceptional conditions
always @(*) begin
    // Check for overflow
    if (norm_exp == {EXP_WIDTH{1'b1}}) begin
        // If overflow, set exception flag
        exception_flags = 3'b001;
    end else if (norm_exp == {EXP_WIDTH{1'b0}}) begin
        // If underflow, set exception flag
        exception_flags = 3'b010;
    end else if (a[WIDTH-1:0] == {WIDTH{1'b0}} || b[WIDTH-1:0] == {WIDTH{1'b0}}) begin
        // If invalid operation, set exception flag
        exception_flags = 3'b100;
    end else begin
        // If no exception, clear exception flags
        exception_flags = 3'b000;
    end
end

// Step 8: Construct Output
// Construct the output floating point number
always @(*) begin
    // Construct the output floating point number
    sum = {sign_a, norm_exp, rounded_mant[MANT_WIDTH-1:0]};
end

// Step 9: Implement Pipelining or Sequential Logic (Optional)
// Not implemented in this example, but can be added as needed

// Step 10: Test and Verify
// Not applicable in this code block, but should be done separately

endmodule