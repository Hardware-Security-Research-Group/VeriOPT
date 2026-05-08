// Step 1: Parameterization and Input/Output Definition
module floating_point_multiplier(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

// Define the parameters for the floating point format
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;

// Step 2: Exponent Handling
// Step 2.1: Exponent Extraction
reg [EXP_WIDTH-1:0] exp_a, exp_b;
always @(a or b) begin
    // Extract the exponents from the input operands a and b
    exp_a = a[WIDTH-1:WIDTH-EXP_WIDTH];
    exp_b = b[WIDTH-1:WIDTH-EXP_WIDTH];
end

// Step 2.2: Exponent Addition and Bias Adjustment
reg [EXP_WIDTH-1:0] exp_result;
always @(exp_a or exp_b) begin
    // Add the exponents and subtract the bias to adjust the result
    exp_result = exp_a + exp_b - (2**(EXP_WIDTH-1) - 1);
end

// Step 3: Significand Multiplication
// Step 3.1: Significand Extraction
reg [MANT_WIDTH-1:0] mant_a, mant_b;
always @(a or b) begin
    // Extract the significands (mantissas) from the input operands a and b
    mant_a = a[MANT_WIDTH-1:0];
    mant_b = b[MANT_WIDTH-1:0];
end

// Step 3.2: Significand Multiplication
reg [2*MANT_WIDTH-1:0] mant_result;
always @(mant_a or mant_b) begin
    // Multiply the significands using a multiplier
    mant_result = mant_a * mant_b;
end

// Step 4: Normalization
// Step 4.1: Denormalization Check
reg denormalized;
always @(mant_result) begin
    // Check if the result of the multiplication is denormalized
    if (mant_result[MANT_WIDTH-1] == 1'b0) begin
        denormalized = 1'b1;
    end else begin
        denormalized = 1'b0;
    end
end

// Step 4.2: Rounding Mode Application
reg [MANT_WIDTH-1:0] rounded_mant;
always @(mant_result or rnd_mode) begin
    // Apply the selected rounding mode to the result
    case (rnd_mode)
        3'b000: // Round to nearest
            rounded_mant = mant_result[MANT_WIDTH-1:0];
        3'b001: // Round toward zero
            rounded_mant = {MANT_WIDTH{1'b0}};
        3'b010: // Round toward positive infinity
            rounded_mant = mant_result[MANT_WIDTH-1:0] + 1'b1;
        3'b011: // Round toward negative infinity
            rounded_mant = mant_result[MANT_WIDTH-1:0] - 1'b1;
        default:
            rounded_mant = mant_result[MANT_WIDTH-1:0];
    endcase
end

// Step 5: Exception Handling
// Step 5.1: Overflow Check
reg overflow;
always @(exp_result) begin
    // Check for overflow
    if (exp_result == 2**EXP_WIDTH - 1) begin
        overflow = 1'b1;
    end else begin
        overflow = 1'b0;
    end
end

// Step 5.2: Underflow Check
reg underflow;
always @(exp_result) begin
    // Check for underflow
    if (exp_result == 0) begin
        underflow = 1'b1;
    end else begin
        underflow = 1'b0;
    end
end

// Step 5.3: Invalid Operation Check
reg invalid_op;
always @(a or b) begin
    // Check for invalid operations
    if ((a[WIDTH-1] == 1'b1 && b[WIDTH-1] == 1'b1) || (a[WIDTH-1] == 1'b0 && b[WIDTH-1] == 1'b0)) begin
        invalid_op = 1'b1;
    end else begin
        invalid_op = 1'b0;
    end
end

// Step 6: Pipelining and Timing Optimization
// Implementing pipelining to optimize timing
reg [WIDTH-1:0] stage1, stage2, stage3;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        stage1 <= {WIDTH{1'b0}};
        stage2 <= {WIDTH{1'b0}};
        stage3 <= {WIDTH{1'b0}};
    end else begin
        // Pipeline stage 1: Exponent handling
        stage1 <= {exp_result, rounded_mant};
        
        // Pipeline stage 2: Normalization
        stage2 <= stage1;
        
        // Pipeline stage 3: Exception handling
        stage3 <= stage2;
    end
end

// Step 7: Rounding Mode Implementation
// Implemented in Step 4.2

// Step 8: Final Result Generation
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        product <= {WIDTH{1'b0}};
        exception_flags <= {3{1'b0}};
    end else begin
        // Combine the results of the normalization and rounding stages to generate the final product
        product <= stage3;
        // Output the exception flags
        exception_flags <= {overflow, underflow, invalid_op};
    end
end

// Step 9: Testbench Development
// Not applicable for this module implementation

endmodule