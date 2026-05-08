// Step 1: Define the Floating Point Format and Parameters
// Define the parameters for the floating point format
`define WIDTH 32
`define EXP_WIDTH 8
`define MANT_WIDTH 23
`define BIAS (2 ** (`EXP_WIDTH - 1)) - 1

// Top-level module
module floating_point_multiplier #(
    parameter EXP_WIDTH = 8,
    parameter MANT_WIDTH = 23,
    parameter WIDTH = 1 + EXP_WIDTH + MANT_WIDTH
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [WIDTH-1:0] product,
    output reg [2:0] exception_flags
);

// Step 2: Extract Exponents and Mantissas from Input Operands
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH-1:0] mant_a, mant_b;
assign exp_a = a[EXP_WIDTH + MANT_WIDTH - 1 : MANT_WIDTH];
assign exp_b = b[EXP_WIDTH + MANT_WIDTH - 1 : MANT_WIDTH];
assign mant_a = a[MANT_WIDTH - 1 : 0];
assign mant_b = b[MANT_WIDTH - 1 : 0];

// Step 3: Add Exponents and Subtract Bias
reg [EXP_WIDTH-1:0] exp_sum;
reg [EXP_WIDTH-1:0] exp_result;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_sum <= 0;
    end else begin
        exp_sum <= exp_a + exp_b;
        exp_result <= exp_sum - `BIAS;
    end
end

// Step 4: Multiply Mantissas
reg [2 * MANT_WIDTH - 1 : 0] mant_product;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_product <= 0;
    end else begin
        mant_product <= mant_a * mant_b;
    end
end

// Step 5: Normalize the Result
reg [2 * MANT_WIDTH - 1 : 0] mant_normalized;
reg [EXP_WIDTH-1:0] exp_normalized;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_normalized <= 0;
        exp_normalized <= 0;
    end else begin
        // Normalize mantissa
        if (mant_product[MANT_WIDTH - 1] == 1) begin
            mant_normalized <= mant_product >> 1;
            exp_normalized <= exp_result + 1;
        end else begin
            mant_normalized <= mant_product;
            exp_normalized <= exp_result;
        end
    end
end

// Step 6: Handle Exceptional Conditions
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exception_flags <= 0;
    end else begin
        // Check for overflow
        if (exp_normalized >= 2 ** EXP_WIDTH - 1) begin
            exception_flags <= 3'b001; // Overflow
        end
        // Check for underflow
        else if (exp_normalized <= 0) begin
            exception_flags <= 3'b010; // Underflow
        end
        // Check for invalid operation
        else if (a == 0 || b == 0) begin
            exception_flags <= 3'b100; // Invalid operation
        end
        // No exception
        else begin
            exception_flags <= 0;
        end
    end
end

// Step 7: Implement Pipelining (Optional)
// We will implement a 3-stage pipeline: 
// Stage 1: Exponent addition and subtraction
// Stage 2: Mantissa multiplication
// Stage 3: Normalization and exception handling
reg [EXP_WIDTH-1:0] exp_stage1;
reg [2 * MANT_WIDTH - 1 : 0] mant_stage1;
reg [2 * MANT_WIDTH - 1 : 0] mant_stage2;
reg [EXP_WIDTH-1:0] exp_stage2;
reg [2 * MANT_WIDTH - 1 : 0] mant_stage3;
reg [EXP_WIDTH-1:0] exp_stage3;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_stage1 <= 0;
        mant_stage1 <= 0;
        mant_stage2 <= 0;
        exp_stage2 <= 0;
        mant_stage3 <= 0;
        exp_stage3 <= 0;
    end else begin
        // Stage 1: Exponent addition and subtraction
        exp_stage1 <= exp_a + exp_b - `BIAS;
        mant_stage1 <= mant_a * mant_b;
        
        // Stage 2: Mantissa multiplication
        mant_stage2 <= mant_stage1;
        exp_stage2 <= exp_stage1;
        
        // Stage 3: Normalization and exception handling
        if (mant_stage2[MANT_WIDTH - 1] == 1) begin
            mant_stage3 <= mant_stage2 >> 1;
            exp_stage3 <= exp_stage2 + 1;
        end else begin
            mant_stage3 <= mant_stage2;
            exp_stage3 <= exp_stage2;
        end
    end
end

// Step 8: Implement Rounding Mode Logic (Optional)
// We will implement a simple rounding mode logic
// Round to nearest even (RNE)
reg [2 * MANT_WIDTH - 1 : 0] mant_rounded;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_rounded <= 0;
    end else begin
        case (rnd_mode)
            3'b000: begin // RNE
                if (mant_stage3[MANT_WIDTH] == 1 && mant_stage3[MANT_WIDTH - 1] == 1) begin
                    mant_rounded <= mant_stage3 + 1;
                end else begin
                    mant_rounded <= mant_stage3;
                end
            end
            3'b001: begin // RTP (Round towards positive infinity)
                mant_rounded <= mant_stage3 + 1;
            end
            3'b010: begin // RTN (Round towards negative infinity)
                mant_rounded <= mant_stage3;
            end
            3'b011: begin // RTZ (Round towards zero)
                mant_rounded <= mant_stage3;
            end
            default: begin
                mant_rounded <= mant_stage3;
            end
        endcase
    end
end

// Step 9: Assemble the Final Result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        product <= 0;
    end else begin
        // Assemble final result
        product <= {exp_stage3, mant_rounded[MANT_WIDTH - 1 : 0]};
    end
end

// Step 10: Test and Verify
// We will add a simple test and verification logic
reg [WIDTH-1:0] test_a, test_b;
reg [2:0] test_rnd_mode;
reg [WIDTH-1:0] expected_product;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        test_a <= 0;
        test_b <= 0;
        test_rnd_mode <= 0;
        expected_product <= 0;
    end else begin
        // Test case 1: a = 1.0, b = 2.0, rnd_mode = RNE
        test_a <= 32'h3f800000;
        test_b <= 32'h40000000;
        test_rnd_mode <= 3'b000;
        expected_product <= 32'h7f800000;
        
        // Check if the product is correct
        if (product != expected_product) begin
            $display("Test failed!");
        end else begin
            $display("Test passed!");
        end
    end
end

endmodule