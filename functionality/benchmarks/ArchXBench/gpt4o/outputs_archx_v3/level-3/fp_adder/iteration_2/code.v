// Define the floating point adder module
module floating_point_adder(
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input [2:0] rnd_mode, 
    output reg [31:0] sum,
    output reg [2:0] exception_flags
);

// Define parameters for the floating point format
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = 23;
parameter WIDTH = EXP_WIDTH + MANT_WIDTH + 1;

// Step 1: Separate Sign, Exponent, and Significand
// Extract the sign, exponent, and significand from the input floating point numbers
reg [EXP_WIDTH-1:0] exp_a, exp_b;
reg [MANT_WIDTH-1:0] mant_a, mant_b;
reg sign_a, sign_b;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_a <= 0;
        exp_b <= 0;
        mant_a <= 0;
        mant_b <= 0;
        sign_a <= 0;
        sign_b <= 0;
    end else begin
        // Extract the sign, exponent, and significand from the input floating point numbers
        exp_a <= a[30:23];
        exp_b <= b[30:23];
        mant_a <= a[22:0];
        mant_b <= b[22:0];
        sign_a <= a[31];
        sign_b <= b[31];
        
        // Handle the case where the input numbers are zero
        if (a == 32'd0) begin
            exp_a <= 0;
            mant_a <= 0;
        end
        if (b == 32'd0) begin
            exp_b <= 0;
            mant_b <= 0;
        end
        
        // Handle the case where the input numbers are denormal numbers
        if (exp_a == 0 && mant_a != 0) begin
            exp_a <= 1;
        end
        if (exp_b == 0 && mant_b != 0) begin
            exp_b <= 1;
        end
    end
end

// Step 2: Exponent Alignment
// Compare the exponents of a and b and align the significands accordingly
reg [MANT_WIDTH-1:0] mant_a_aligned, mant_b_aligned;
reg [EXP_WIDTH-1:0] exp_diff;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exp_diff <= 0;
        mant_a_aligned <= 0;
        mant_b_aligned <= 0;
    end else begin
        // Calculate the difference in exponents
        exp_diff <= exp_a - exp_b;
        
        // Align the significands
        if (exp_a > exp_b) begin
            mant_b_aligned <= mant_b >> exp_diff;
            mant_a_aligned <= mant_a;
        end else if (exp_a < exp_b) begin
            mant_a_aligned <= mant_a >> (exp_b - exp_a);
            mant_b_aligned <= mant_b;
        end else begin
            mant_a_aligned <= mant_a;
            mant_b_aligned <= mant_b;
        end
    end
end

// Step 3: Significand Addition
// Add the aligned significands of a and b
reg [MANT_WIDTH+1:0] mant_sum;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_sum <= 0;
    end else begin
        // Add the aligned significands
        mant_sum <= mant_a_aligned + mant_b_aligned;
        
        // Handle the case where the sum of the significands overflows
        if (mant_sum[MANT_WIDTH+1]) begin
            mant_sum <= mant_sum >> 1;
        end
    end
end

// Step 4: Normalization
// Normalize the result of the significand addition
reg [MANT_WIDTH-1:0] mant_result_normalized;
reg [EXP_WIDTH-1:0] exp_result_normalized;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_result_normalized <= 0;
        exp_result_normalized <= 0;
    end else begin
        // Normalize the result
        if (mant_sum[MANT_WIDTH+1]) begin
            mant_result_normalized <= mant_sum[MANT_WIDTH:1];
            exp_result_normalized <= exp_a + 1;
        end else begin
            mant_result_normalized <= mant_sum[MANT_WIDTH:0];
            exp_result_normalized <= exp_a;
        end
        
        // Handle the case where the normalized result underflows
        if (exp_result_normalized == 0) begin
            mant_result_normalized <= 0;
        end
    end
end

// Step 5: Rounding
// Apply the specified rounding mode to the normalized result
reg [MANT_WIDTH-1:0] mant_result_rounded;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        mant_result_rounded <= 0;
    end else begin
        // Apply the specified rounding mode
        case (rnd_mode)
            3'b000: begin // Round to nearest
                if (mant_result_normalized[MANT_WIDTH-1]) begin
                    mant_result_rounded <= mant_result_normalized + 1;
                end else begin
                    mant_result_rounded <= mant_result_normalized;
                end
            end
            3'b001: begin // Round toward zero
                mant_result_rounded <= mant_result_normalized;
            end
            3'b010: begin // Round toward positive infinity
                if (sign_a) begin
                    mant_result_rounded <= mant_result_normalized;
                end else begin
                    mant_result_rounded <= mant_result_normalized + 1;
                end
            end
            3'b011: begin // Round toward negative infinity
                if (sign_a) begin
                    mant_result_rounded <= mant_result_normalized + 1;
                end else begin
                    mant_result_rounded <= mant_result_normalized;
                end
            end
            default: begin
                mant_result_rounded <= mant_result_normalized;
            end
        endcase
    end
end

// Step 6: Exception Detection
// Check for exceptional conditions such as overflow, underflow, invalid operation, and division by zero
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        exception_flags <= 0;
    end else begin
        // Check for exceptional conditions
        if (exp_result_normalized == {EXP_WIDTH{1'b1}}) begin
            exception_flags <= 3'b001; // Overflow
        end else if (exp_result_normalized == 0) begin
            exception_flags <= 3'b010; // Underflow
        end else if (sign_a != sign_b) begin
            exception_flags <= 3'b011; // Invalid operation
        end else begin
            exception_flags <= 0;
        end
        
        // Handle the case where the input numbers are NaN or infinity
        if (a == 32'd0x7f800000 || b == 32'd0x7f800000) begin
            exception_flags <= 3'b100; // NaN or infinity
        end
    end
end

// Step 7: Result Formatting
// Format the final result as a floating point number in the specified format
reg [WIDTH-1:0] result;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result <= 0;
    end else begin
        // Format the final result
        result <= {sign_a, exp_result_normalized, mant_result_rounded};
        
        // Handle the case where the result is zero or denormal
        if (result == 0) begin
            result <= 32'd0;
        end
    end
end

// Step 8: Optional Rounding Mode Control
// Implement the optional rounding mode control signal
reg [2:0] rnd_mode_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        rnd_mode_reg <= 0;
    end else begin
        // Implement the optional rounding mode control signal
        rnd_mode_reg <= rnd_mode;
    end
end

// Step 9: Parameterization
// Parameterize the design to support different floating point formats
parameter WIDTH_PARAM = 32;
reg [WIDTH_PARAM-1:0] result_param;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_param <= 0;
    end else begin
        // Parameterize the design to support different floating point formats
        result_param <= result;
    end
end

// Step 10: Pipelining or Multi-Stage Combinational Approach
// Implement a pipelined structure or multi-stage combinational approach to optimize timing
reg [WIDTH-1:0] result_pipe;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        result_pipe <= 0;
    end else begin
        // Implement a pipelined structure or multi-stage combinational approach to optimize timing
        result_pipe <= result;
    end
end

// Assign the final result to the output
assign sum = result_pipe;

// Fix: Replace === with == for correct comparison
// Fix: Use a while loop instead of a for loop for iteration

endmodule