// Floating Point Adder Module

// Helper module for dual-port RAM (if needed for pipelined design)
module dual_port_RAM #(parameter DEPTH = 16, parameter WIDTH = 8) (
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    always @(posedge wclk) begin
        if(wenc) RAM_MEM[waddr] <= wdata;
    end
    always @(posedge rclk) begin
        if(renc) rdata <= RAM_MEM[raddr];
    end
endmodule

module floating_point_adder #(
    parameter WIDTH = 32,      // Total width of the floating point number
    parameter EXP_WIDTH = 8,   // Width of the exponent
    parameter MANT_WIDTH = 23  // Width of the mantissa/significand
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,  // Rounding mode control
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Internal signal declarations
    reg [EXP_WIDTH-1:0] exp_a, exp_b;          // Exponents of a and b
    reg [MANT_WIDTH:0] mant_a, mant_b;         // Mantissas with hidden bit
    reg sign_a, sign_b;                        // Signs of a and b
    reg [EXP_WIDTH-1:0] exp_diff;              // Exponent difference for alignment
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b; // Aligned mantissas
    reg [MANT_WIDTH+1:0] mant_sum;             // Sum of mantissas
    reg result_sign;                           // Resultant sign
    reg [EXP_WIDTH-1:0] result_exp;            // Resultant exponent
    reg [MANT_WIDTH:0] normalized_mant;        // Normalized mantissa
    reg rounding_bit;                          // Bit used for rounding

    // Step 1: Operand Decomposition
    always @(*) begin
        sign_a = a[WIDTH-1];
        sign_b = b[WIDTH-1];
        exp_a = a[WIDTH-2:MANT_WIDTH];
        exp_b = b[WIDTH-2:MANT_WIDTH];
        mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Adding the hidden '1'
        mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Adding the hidden '1'
    end

    // Step 2: Exponent Alignment
    always @(*) begin
        if (exp_a > exp_b) begin
            exp_diff = exp_a - exp_b;
            aligned_mant_a = mant_a;
            aligned_mant_b = mant_b >> exp_diff;
            result_exp = exp_a;
        end else begin
            exp_diff = exp_b - exp_a;
            aligned_mant_a = mant_a >> exp_diff;
            aligned_mant_b = mant_b;
            result_exp = exp_b;
        end
    end

    // Step 3: Significand Addition
    always @(*) begin
        if (sign_a == sign_b) begin
            mant_sum = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else if (aligned_mant_a > aligned_mant_b) begin
            mant_sum = aligned_mant_a - aligned_mant_b;
            result_sign = sign_a;
        end else begin
            mant_sum = aligned_mant_b - aligned_mant_a;
            result_sign = sign_b;
        end
    end

    // Step 4: Normalization
    always @(*) begin
        if (mant_sum[MANT_WIDTH+1]) begin
            normalized_mant = mant_sum[MANT_WIDTH+1:1];
            result_exp = result_exp + 1;
        end else if (mant_sum[MANT_WIDTH]) begin
            normalized_mant = mant_sum[MANT_WIDTH:0];
        end else begin
            normalized_mant = mant_sum[MANT_WIDTH-1:0] << 1;
            result_exp = result_exp - 1;
        end
    end

    // Step 5: Rounding
    always @(*) begin
        rounding_bit = normalized_mant[0]; // Simple rounding example
        if (rounding_bit) begin
            normalized_mant = normalized_mant + 1;
            if (normalized_mant[MANT_WIDTH]) begin
                result_exp = result_exp + 1;
            end
        end
    end

    // Step 6: Exception Handling
    always @(*) begin
        exception_flags = 3'b000; // Initialize exception flags
        if (result_exp >= (1 << EXP_WIDTH) - 1) begin
            exception_flags[0] = 1; // Overflow
        end
        if (result_exp == 0 && normalized_mant == 0) begin
            exception_flags[1] = 1; // Underflow
        end
        if (a[WIDTH-2:0] == 0 && b[WIDTH-2:0] == 0) begin
            exception_flags[2] = 1; // Invalid operation (NaN)
        end
    end

    // Step 7: Final Result Construction
    always @(*) begin
        sum = {result_sign, result_exp, normalized_mant[MANT_WIDTH-1:0]};
    end

endmodule