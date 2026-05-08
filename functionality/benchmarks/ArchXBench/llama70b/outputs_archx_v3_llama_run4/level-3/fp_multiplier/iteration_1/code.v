// Step 1: Floating Point Format Definition
// Define the floating point format (e.g., IEEE 754 single-precision or double-precision) and its components (sign bit, exponent, and significand)
module floating_point_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode,
    output reg [31:0] product,
    output reg [2:0] exception_flags
);

// Define the floating point format parameters
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = 32;

// Step 2: Exponent Handling
// Implement the exponent addition logic by adding the exponents of the two operands
reg [EXP_WIDTH-1:0] exp_a;
reg [EXP_WIDTH-1:0] exp_b;
reg [EXP_WIDTH-1:0] exp_product;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_a <= {EXP_WIDTH{1'b0}};
        exp_b <= {EXP_WIDTH{1'b0}};
    end else begin
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        exp_product <= exp_a + exp_b - {EXP_WIDTH{1'b1}}; // bias adjustment
    end
end

// Step 3: Significand Multiplication
// Multiply the significands (mantissas) of the two operands
reg [MANT_WIDTH-1:0] mant_a;
reg [MANT_WIDTH-1:0] mant_b;
reg [2*MANT_WIDTH-1:0] mant_product;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_a <= {MANT_WIDTH{1'b0}};
        mant_b <= {MANT_WIDTH{1'b0}};
    end else begin
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        mant_product <= mant_a * mant_b;
    end
end

// Step 4: Normalization
// Implement a normalization stage that shifts the result as required
reg [MANT_WIDTH-1:0] mant_normalized;
reg [EXP_WIDTH-1:0] exp_normalized;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_normalized <= {MANT_WIDTH{1'b0}};
        exp_normalized <= {EXP_WIDTH{1'b0}};
    end else begin
        // Normalize the result
        if (mant_product[2*MANT_WIDTH-1]) begin
            mant_normalized <= mant_product[MANT_WIDTH-1:0];
            exp_normalized <= exp_product + 1'b1;
        end else begin
            mant_normalized <= {1'b0, mant_product[MANT_WIDTH-2:0]};
            exp_normalized <= exp_product;
        end
    end
end

// Step 5: Exception Handling
// Implement exception handling logic to detect and signal overflow, underflow, invalid operations, and any other specified conditions
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exception_flags <= {3{1'b0}};
    end else begin
        if (exp_normalized == {EXP_WIDTH{1'b1}}) begin // overflow
            exception_flags <= 3'd1;
        end else if (exp_normalized == {EXP_WIDTH{1'b0}}) begin // underflow
            exception_flags <= 3'd2;
        end else if (a[31] == 1'b1 || b[31] == 1'b1) begin // NaN or infinity
            exception_flags <= 3'd3;
        end else begin
            exception_flags <= {3{1'b0}};
        end
    end
end

// Step 6: Rounding Mode Control
// Implement the rounding mode control logic to select the desired rounding strategy
reg [MANT_WIDTH-1:0] mant_rounded;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_rounded <= {MANT_WIDTH{1'b0}};
    end else begin
        case (rnd_mode)
            3'd0: begin // round to nearest
                mant_rounded <= mant_normalized + 1'b1;
            end
            3'd1: begin // round toward zero
                mant_rounded <= mant_normalized;
            end
            3'd2: begin // round toward infinity
                mant_rounded <= mant_normalized + 1'b1;
            end
            3'd3: begin // round toward negative infinity
                mant_rounded <= mant_normalized;
            end
            default: begin
                mant_rounded <= mant_normalized;
            end
        endcase
    end
end

// Step 7: Output Generation
// Generate the product output based on the computed result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        product <= {WIDTH{1'b0}};
    end else begin
        product <= {a[31], exp_normalized, mant_rounded};
    end
end

// Step 8: Parameterization
// No need to re-declare parameters here, they are already defined in the module definition
// FIX: Removed re-declaration of WIDTH, EXP_WIDTH, and MANT_WIDTH parameters
// parameter WIDTH = 32;
// parameter EXP_WIDTH = 8;
// parameter MANT_WIDTH = 23;

// Step 9: Pipelining and Timing Optimization
// Implement pipelining to improve timing
reg [WIDTH-1:0] product_pipe;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        product_pipe <= {WIDTH{1'b0}};
    end else begin
        product_pipe <= product;
    end
end

// Step 10: Testing and Verification
// Note: This step is not implemented in the code, but it is recommended to include a testbench to verify the correctness of the floating point multiplier

endmodule