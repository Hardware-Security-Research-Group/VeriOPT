// Step 1: Parameter Definition and Module Declaration
module floating_point_multiplier(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);
parameter EXP_WIDTH = 8; // Exponent width
parameter MANT_WIDTH = 23; // Mantissa width
parameter WIDTH = EXP_WIDTH + MANT_WIDTH + 1; // Total width

// Step 2: Input Operand Parsing and Unpacking
reg [EXP_WIDTH-1:0] a_exp, b_exp; // Exponents
reg [MANT_WIDTH-1:0] a_mant, b_mant; // Mantissas
reg a_sign, b_sign; // Signs
always @(*) begin
    // Unpack input operands
    a_sign <= a[WIDTH-1];
    a_exp <= a[WIDTH-2:WIDTH-EXP_WIDTH-1];
    a_mant <= a[WIDTH-EXP_WIDTH-2:0];
    b_sign <= b[WIDTH-1];
    b_exp <= b[WIDTH-2:WIDTH-EXP_WIDTH-1];
    b_mant <= b[WIDTH-EXP_WIDTH-2:0];
end

// Step 3: Exponent Addition and Bias Adjustment
reg [EXP_WIDTH-1:0] sum_exp; // Sum of exponents
reg [EXP_WIDTH-1:0] bias; // Bias value
always @(*) begin
    // Add exponents and subtract bias
    sum_exp <= a_exp + b_exp;
    bias <= {1'b1, {EXP_WIDTH-1{1'b0}}}; // Bias value (2^(EXP_WIDTH-1) - 1)
    sum_exp <= sum_exp - bias;
end

// Step 4: Significand Multiplication and Bit Growth Management
reg [2*MANT_WIDTH-1:0] product_mant; // Product of mantissas
always @(*) begin
    // Multiply mantissas
    product_mant <= a_mant * b_mant;
end

// Step 5: Normalization and Rounding
reg [MANT_WIDTH-1:0] normalized_mant; // Normalized mantissa
reg [EXP_WIDTH-1:0] normalized_exp; // Normalized exponent
always @(*) begin
    // Normalize mantissa and adjust exponent
    if (product_mant[MANT_WIDTH-1]) begin
        normalized_mant <= product_mant[MANT_WIDTH-1:0];
        normalized_exp <= sum_exp + 1'b1;
    end else begin
        normalized_mant <= product_mant[MANT_WIDTH-2:0];
        normalized_exp <= sum_exp;
    end
end

// Step 6: Exception Handling and Flag Generation
reg overflow, underflow, invalid; // Exception flags
always @(*) begin
    // Check for exceptions
    if (normalized_exp >= {EXP_WIDTH{1'b1}}) begin
        overflow <= 1'b1;
    end else if (normalized_exp < {EXP_WIDTH{1'b0}}) begin
        underflow <= 1'b1;
    end else if (a_sign == 1'b1 && b_sign == 1'b1) begin
        invalid <= 1'b1;
    end
    exception_flags <= {overflow, underflow, invalid};
end

// Step 7: Product Formation and Output
always @(*) begin
    // Form final product
    if (a_sign == b_sign) begin
        product <= {1'b0, normalized_exp, normalized_mant};
    end else begin
        product <= {1'b1, normalized_exp, normalized_mant};
    end
end

// Step 8: Pipelining and Clocking (Optional)
// Not implemented in this example

// Step 9: Parameterization and Flexibility
// Implemented through parameter definitions

// Step 10: Verification and Testing
// Not implemented in this example
endmodule