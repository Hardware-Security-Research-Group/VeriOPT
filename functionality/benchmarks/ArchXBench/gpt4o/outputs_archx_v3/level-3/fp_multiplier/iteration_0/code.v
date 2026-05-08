// Step 1: Parameter Declaration
module floating_point_multiplier(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, // Optional: specifies the rounding mode
    output reg [31:0] product,
    output reg [2:0] exception_flags
);

// Parameters for the width of the floating point number
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;

// Bias calculation
parameter BIAS = 2**(EXP_WIDTH-1) - 1;

// Step 2: Floating Point Number Decomposition
reg [EXP_WIDTH-1:0] a_exp;
reg [MANT_WIDTH-1:0] a_mant;
reg a_sign;
reg [EXP_WIDTH-1:0] b_exp;
reg [MANT_WIDTH-1:0] b_mant;
reg b_sign;

always @(a or b) begin
    // Decompose input floating point numbers
    a_exp = a[30:23];
    a_mant = a[22:0];
    a_sign = a[31];
    b_exp = b[30:23];
    b_mant = b[22:0];
    b_sign = b[31];
end

// Step 3: Exponent Addition and Bias Adjustment
reg [EXP_WIDTH-1:0] sum_exp;
reg [EXP_WIDTH-1:0] result_exp;

always @(a_exp or b_exp) begin
    // Add exponents and subtract bias
    sum_exp = a_exp + b_exp - BIAS;
    result_exp = sum_exp;
end

// Step 4: Mantissa Multiplication
reg [MANT_WIDTH*2-1:0] mant_product;

always @(a_mant or b_mant) begin
    // Multiply mantissas
    mant_product = a_mant * b_mant;
end

// Step 5: Normalization
reg [MANT_WIDTH-1:0] result_mant;
reg [EXP_WIDTH-1:0] result_exp_normalized;
reg [1:0] shift_amount;

always @(mant_product or result_exp) begin
    // Normalize result
    if (mant_product[MANT_WIDTH*2-1]) begin
        // Shift left
        shift_amount = 1;
    end else if (mant_product[MANT_WIDTH*2-2]) begin
        // No shift
        shift_amount = 0;
    end else begin
        // Shift right
        shift_amount = -1;
    end
    result_mant = mant_product[MANT_WIDTH*2-2:MANT_WIDTH-1] >> shift_amount;
    result_exp_normalized = result_exp + shift_amount;
end

// Step 6: Exception Handling
reg overflow;
reg underflow;
reg invalid;
reg zero;
reg infinity;
reg nan;

always @(result_exp_normalized or a_exp or b_exp or a_mant or b_mant) begin
    // Handle exceptions
    if (result_exp_normalized == 2**EXP_WIDTH - 1) begin
        overflow = 1;
    end else if (result_exp_normalized == 0) begin
        underflow = 1;
    end else if (a_exp == 0 && a_mant == 0 && b_exp == 0 && b_mant == 0) begin
        zero = 1;
    end else if (a_exp == 2**EXP_WIDTH - 1 && a_mant == 0 && b_exp == 2**EXP_WIDTH - 1 && b_mant == 0) begin
        infinity = 1;
    end else if (a_exp == 2**EXP_WIDTH - 1 && a_mant != 0 || b_exp == 2**EXP_WIDTH - 1 && b_mant != 0) begin
        nan = 1;
    end else begin
        overflow = 0;
        underflow = 0;
        invalid = 0;
        zero = 0;
        infinity = 0;
        nan = 0;
    end
end

// Step 7: Pipelining (Optional)
// Implement pipelining for better performance
reg [MANT_WIDTH-1:0] result_mant_pipeline;
reg [EXP_WIDTH-1:0] result_exp_pipeline;
reg [1:0] shift_amount_pipeline;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_mant_pipeline <= 0;
        result_exp_pipeline <= 0;
        shift_amount_pipeline <= 0;
    end else begin
        result_mant_pipeline <= result_mant;
        result_exp_pipeline <= result_exp_normalized;
        shift_amount_pipeline <= shift_amount;
    end
end

// Step 8: Output Generation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        product <= 0;
        exception_flags <= 0;
    end else begin
        // Generate product and exception flags
        if (overflow) begin
            product <= {1, 2**EXP_WIDTH - 1, {MANT_WIDTH{1'b0}}};
        end else if (underflow) begin
            product <= {1, 0, {MANT_WIDTH{1'b0}}};
        end else if (zero) begin
            product <= {1, 0, {MANT_WIDTH{1'b0}}};
        end else if (infinity) begin
            product <= {1, 2**EXP_WIDTH - 1, {MANT_WIDTH{1'b0}}};
        end else if (nan) begin
            product <= {1, 2**EXP_WIDTH - 1, {MANT_WIDTH{1'b1}}};
        end else begin
            product <= {a_sign ^ b_sign, result_exp_pipeline, result_mant_pipeline};
        end
        exception_flags <= {overflow, underflow, invalid};
    end
end

// Step 9: Rounding Mode Selection (Optional)
// Implement rounding mode selection
reg [2:0] rounding_mode;

always @(rnd_mode) begin
    // Select rounding mode
    case (rnd_mode)
        3'b000: rounding_mode = 0; // Round to nearest
        3'b001: rounding_mode = 1; // Round toward zero
        3'b010: rounding_mode = 2; // Round toward positive infinity
        3'b011: rounding_mode = 3; // Round toward negative infinity
        default: rounding_mode = 0;
    endcase
end

// Step 10: Testing and Verification
// Implement testing and verification
reg [31:0] expected_product;
reg [2:0] expected_exception_flags;
reg test_pass;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        expected_product <= 0;
        expected_exception_flags <= 0;
        test_pass <= 0;
    end else begin
        // Verify product and exception flags
        if (product == expected_product && exception_flags == expected_exception_flags) begin
            test_pass <= 1;
        end else begin
            test_pass <= 0;
        end
        // Test denormalized numbers
        if (a_exp == 0 && a_mant != 0 || b_exp == 0 && b_mant != 0) begin
            // Handle denormalized numbers
            expected_product <= {a_sign ^ b_sign, result_exp_pipeline, result_mant_pipeline};
            expected_exception_flags <= {overflow, underflow, invalid};
        end
        // Test edge cases
        if (a == 0 && b == 0) begin
            // Handle zero inputs
            expected_product <= 0;
            expected_exception_flags <= 0;
        end else if (a == 2**EXP_WIDTH - 1 && b == 2**EXP_WIDTH - 1) begin
            // Handle infinity inputs
            expected_product <= {1, 2**EXP_WIDTH - 1, {MANT_WIDTH{1'b0}}};
            expected_exception_flags <= {1, 0, 0};
        end
    end
end

endmodule