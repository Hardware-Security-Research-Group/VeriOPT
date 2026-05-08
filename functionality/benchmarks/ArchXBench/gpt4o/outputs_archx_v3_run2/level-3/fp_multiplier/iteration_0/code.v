module floating_point_multiplier#(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

// Step 1: Unpacking Operands
wire sign_a = a[WIDTH-1];
wire sign_b = b[WIDTH-1];
wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
wire [MANT_WIDTH-1:0] mant_a = a[MANT_WIDTH-1:0];
wire [MANT_WIDTH-1:0] mant_b = b[MANT_WIDTH-1:0];

// Step 2: Sign Calculation
wire sign_product = sign_a ^ sign_b;

// Step 3: Exponent Addition and Bias Adjustment
wire [EXP_WIDTH:0] exp_sum = exp_a + exp_b;
wire [EXP_WIDTH:0] bias_adjusted_exp = exp_sum - ((1 << (EXP_WIDTH-1)) - 1);

// Step 4: Mantissa Multiplication
wire [2*MANT_WIDTH-1:0] mant_product = mant_a * mant_b;

// Step 5: Normalization
reg [MANT_WIDTH:0] normalized_mant;
reg [EXP_WIDTH:0] exp_product;
always @(*) begin
    if (mant_product[2*MANT_WIDTH-1]) begin
        normalized_mant = mant_product[2*MANT_WIDTH-1:MANT_WIDTH];
        exp_product = bias_adjusted_exp + 1;
    end else begin
        normalized_mant = mant_product[2*MANT_WIDTH-2:MANT_WIDTH-1];
        exp_product = bias_adjusted_exp;
    end
end

// Step 6: Rounding (Simple round-to-nearest for demonstration)
always @(*) begin
    if (rnd_mode == 3'b000) begin // Round to nearest
        if (normalized_mant[0] == 1'b1) begin
            normalized_mant = normalized_mant + 1;
        end
    end
    // Additional rounding modes can be implemented here
end

// Step 7: Packing the Result
always @(*) begin
    product = {sign_product, exp_product[EXP_WIDTH-1:0], normalized_mant[MANT_WIDTH-1:0]};
end

// Step 8: Exception Handling
always @(*) begin
    exception_flags = 3'b000; // Default: no exception
    if (exp_product >= (1 << EXP_WIDTH) - 1) begin
        exception_flags[0] = 1'b1; // Overflow
    end
    if (exp_product < 0) begin
        exception_flags[1] = 1'b1; // Underflow
    end
    // Additional exception handling can be implemented here
end

endmodule