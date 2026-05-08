// Define a module for floating point adder
module floating_point_adder(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [31:0] sum, // Changed from wire to reg
    output reg [2:0] exception_flags
);

// Define parameters for the floating point format
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = 32;

// Step 1: Parameterization and Module Declaration
// (Already done in the module declaration)

// Step 2: Input Processing and Sign Extraction
reg sign_a, sign_b;
always @(*) begin
    // Extract the sign bits from the input floating point numbers a and b
    sign_a = a[31];
    sign_b = b[31];
end

// Step 3: Exponent Extraction and Comparison
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [EXP_WIDTH-1:0] larger_exp;
always @(*) begin
    // Extract the exponents from the input floating point numbers a and b
    exp_a = a[30:23];
    exp_b = b[30:23];
    
    // Compare the exponents to determine which number has the larger exponent
    if (exp_a > exp_b) begin
        larger_exp = exp_a;
    end else begin
        larger_exp = exp_b;
    end
end

// Step 4: Significand Alignment and Addition
reg [MANT_WIDTH-1:0] mant_a, mant_b;
reg [MANT_WIDTH+1:0] aligned_mant_a, aligned_mant_b;
reg [MANT_WIDTH+1:0] sum_mant;
always @(*) begin
    // Extract the significands from the input floating point numbers a and b
    mant_a = a[22:0];
    mant_b = b[22:0];
    
    // Align the significands based on the exponent difference
    if (exp_a > exp_b) begin
        aligned_mant_a = {1'b1, mant_a};
        aligned_mant_b = {1'b0, mant_b} >> (exp_a - exp_b);
    end else if (exp_b > exp_a) begin
        aligned_mant_a = {1'b0, mant_a} >> (exp_b - exp_a);
        aligned_mant_b = {1'b1, mant_b};
    end else begin
        aligned_mant_a = {1'b1, mant_a};
        aligned_mant_b = {1'b1, mant_b};
    end
    
    // Perform the addition of the aligned significands
    sum_mant = aligned_mant_a + aligned_mant_b;
end

// Step 5: Normalization
reg [EXP_WIDTH-1:0] normalized_exp;
reg [MANT_WIDTH-1:0] normalized_mant;
always @(*) begin
    // Normalize the result of the significand addition
    if (sum_mant[MANT_WIDTH+1]) begin
        normalized_exp = larger_exp + 1;
        normalized_mant = sum_mant[MANT_WIDTH:1];
    end else if (sum_mant[MANT_WIDTH]) begin
        normalized_exp = larger_exp;
        normalized_mant = sum_mant[MANT_WIDTH-1:0];
    end else begin
        normalized_exp = larger_exp - 1;
        normalized_mant = {1'b1, sum_mant[MANT_WIDTH-1:0]};
    end
end

// Step 6: Rounding
reg [MANT_WIDTH-1:0] rounded_mant;
always @(*) begin
    // Implement the rounding logic based on the specified rounding mode (rnd_mode)
    case (rnd_mode)
        3'b000: // Round to nearest
            if (sum_mant[0]) begin
                rounded_mant = normalized_mant + 1;
            end else begin
                rounded_mant = normalized_mant;
            end
        3'b001: // Round toward zero
            rounded_mant = normalized_mant;
        3'b010: // Round toward infinity
            if (sum_mant[0]) begin
                rounded_mant = normalized_mant + 1;
            end else begin
                rounded_mant = normalized_mant;
            end
        3'b011: // Round toward negative infinity
            rounded_mant = normalized_mant;
        default:
            rounded_mant = normalized_mant;
    endcase
end

// Step 7: Exception Detection and Flag Generation
always @(*) begin
    // Detect exceptional conditions such as overflow, underflow, and invalid operations
    if (a[30:23] == {EXP_WIDTH{1'b1}} && a[22:0] != {MANT_WIDTH{1'b0}}) begin
        // NaN
        exception_flags = 3'b100;
        sum = 32'h7FC00000;
    end else if (a[30:23] == {EXP_WIDTH{1'b1}} && a[22:0] == {MANT_WIDTH{1'b0}}) begin
        // Infinity
        exception_flags = 3'b011;
        sum = a;
    end else if (b[30:23] == {EXP_WIDTH{1'b1}} && b[22:0] != {MANT_WIDTH{1'b0}}) begin
        // NaN
        exception_flags = 3'b100;
        sum = 32'h7FC00000;
    end else if (b[30:23] == {EXP_WIDTH{1'b1}} && b[22:0] == {MANT_WIDTH{1'b0}}) begin
        // Infinity
        exception_flags = 3'b011;
        sum = b;
    end else if (normalized_exp == {EXP_WIDTH{1'b1}}) begin
        // Overflow
        exception_flags = 3'b001;
        sum = {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}};
    end else if (normalized_exp == {EXP_WIDTH{1'b0}}) begin
        // Underflow
        exception_flags = 3'b010;
        sum = {sign_a, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
    end else begin
        // No exception
        exception_flags = 3'b000;
        if (sign_a != sign_b) begin
            sum = {1'b1, normalized_exp, rounded_mant};
        end else begin
            sum = {1'b0, normalized_exp, rounded_mant};
        end
    end
end

// Step 8: Output Generation
// No additional logic needed, output generated in exception detection

// Step 9: Pipelining and Timing Optimization
// Implement a simple pipeline to improve timing
reg [31:0] sum_pipeline;
always @(posedge clk) begin
    sum_pipeline <= sum;
end
assign sum = sum_pipeline;

// Step 10: Testing and Verification
// (Not implemented in this example)

endmodule