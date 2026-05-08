// Floating Point Adder Module Implementation
module floating_point_adder #(parameter WIDTH = 32, parameter EXP_WIDTH = 8, parameter MANT_WIDTH = 23) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,       // First floating point operand
    input [WIDTH-1:0] b,       // Second floating point operand
    input [2:0] rnd_mode,      // Rounding mode (optional)
    output reg [WIDTH-1:0] sum, // Result of the floating point addition
    output reg [2:0] exception_flags // Flags for overflow, underflow, etc.
);

    // Step 2: Separate components of input
    wire sign_a = a[WIDTH-1];
    wire sign_b = b[WIDTH-1];
    wire [EXP_WIDTH-1:0] exp_a = a[WIDTH-2:MANT_WIDTH];
    wire [EXP_WIDTH-1:0] exp_b = b[WIDTH-2:MANT_WIDTH];
    wire [MANT_WIDTH:0] mant_a = {1'b1, a[MANT_WIDTH-1:0]}; // Implicit leading 1 for normalized numbers
    wire [MANT_WIDTH:0] mant_b = {1'b1, b[MANT_WIDTH-1:0]}; // Implicit leading 1 for normalized numbers

    // Internal signals
    reg [EXP_WIDTH-1:0] exp_diff;
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
    reg [MANT_WIDTH+1:0] result_mant; // Allow extra bit for addition results
    reg [EXP_WIDTH-1:0] result_exp;
    reg result_sign;

    // Step 3: Exponent alignment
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

    // Step 4: Mantissa addition
    always @(*) begin
        if (sign_a == sign_b) begin
            result_mant = aligned_mant_a + aligned_mant_b;
            result_sign = sign_a;
        end else begin
            if (aligned_mant_a > aligned_mant_b) begin
                result_mant = aligned_mant_a - aligned_mant_b;
                result_sign = sign_a;
            end else begin
                result_mant = aligned_mant_b - aligned_mant_a;
                result_sign = sign_b;
            end
        end
    end

    // Step 5: Normalization
    always @(*) begin
        if (result_mant[MANT_WIDTH+1]) begin
            // If the MSB is set, we need to normalize
            result_mant = result_mant >> 1;
            result_exp = result_exp + 1;
        end
    end

    // Step 6: Rounding (simple round to nearest for demonstration)
    always @(*) begin
        if (rnd_mode == 3'b000) begin // Assuming 3'b000 is round to nearest
            if (result_mant[0]) begin
                result_mant = result_mant + 1;
            end
        end
    end

    // Step 7: Exception handling
    always @(*) begin
        exception_flags = 3'b000;
        if (result_exp >= (1 << EXP_WIDTH) - 1) begin
            exception_flags[0] = 1; // Overflow
        end else if (result_exp == 0) begin
            exception_flags[1] = 1; // Underflow
        end
    end

    // Step 8: Final assembly
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
        end else begin
            sum <= {result_sign, result_exp[MANT_WIDTH-1:0], result_mant[MANT_WIDTH-1:1]};
            exception_flags <= exception_flags;
        end
    end

endmodule