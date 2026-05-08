// Implementation of a floating point adder module

// Define the floating point format parameters
parameter WIDTH = 32;
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = WIDTH - EXP_WIDTH - 1;

// Define the rounding modes
parameter ROUND_NEAREST = 3'b000;
parameter ROUND_TOWARD_ZERO = 3'b001;
parameter ROUND_TOWARD_PLUS_INF = 3'b010;
parameter ROUND_TOWARD_MINUS_INF = 3'b011;

// Define the exception flags
parameter EXCEPTION_OVERFLOW = 3'b001;
parameter EXCEPTION_UNDERFLOW = 3'b010;
parameter EXCEPTION_INVALID_OPERATION = 3'b100;

// Define the floating point adder module
module floating_point_adder(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode, // Optional: controls rounding mode
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Step 1: Floating Point Format Decomposition
    // Separate the input floating point numbers into their sign, exponent, and significand components
    reg [0:0] a_sign, b_sign;
    reg [EXP_WIDTH-1:0] a_exp, b_exp;
    reg [MANT_WIDTH-1:0] a_mant, b_mant;
    assign a_sign = a[WIDTH-1];
    assign a_exp = a[WIDTH-2:WIDTH-EXP_WIDTH-1];
    assign a_mant = a[WIDTH-EXP_WIDTH-2:0];
    assign b_sign = b[WIDTH-1];
    assign b_exp = b[WIDTH-2:WIDTH-EXP_WIDTH-1];
    assign b_mant = b[WIDTH-EXP_WIDTH-2:0];

    // Step 2: Exponent Alignment
    // Compare the exponents of a and b to determine which number has the larger exponent
    reg [EXP_WIDTH-1:0] aligned_exp;
    reg [MANT_WIDTH-1:0] aligned_mant_a, aligned_mant_b;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            aligned_exp <= 0;
            aligned_mant_a <= 0;
            aligned_mant_b <= 0;
        end else if (a_exp > b_exp) begin
            aligned_exp <= a_exp;
            aligned_mant_a <= a_mant;
            aligned_mant_b <= b_mant << (a_exp - b_exp);
        end else if (b_exp > a_exp) begin
            aligned_exp <= b_exp;
            aligned_mant_a <= a_mant << (b_exp - a_exp);
            aligned_mant_b <= b_mant;
        end else begin
            aligned_exp <= a_exp;
            aligned_mant_a <= a_mant;
            aligned_mant_b <= b_mant;
        end
    end

    // Step 3: Significand Addition
    // Perform the addition of the aligned significands
    reg [MANT_WIDTH:0] sum_mant;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            sum_mant <= 0;
        end else if (a_sign == b_sign) begin
            sum_mant <= aligned_mant_a + aligned_mant_b;
        end else begin
            sum_mant <= aligned_mant_a - aligned_mant_b;
        end
    end

    // Step 4: Normalization
    // Check if the result of the significand addition is not normalized
    reg [EXP_WIDTH-1:0] normalized_exp;
    reg [MANT_WIDTH-1:0] normalized_mant;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            normalized_exp <= 0;
            normalized_mant <= 0;
        end else if (sum_mant[MANT_WIDTH]) begin
            normalized_exp <= aligned_exp + 1;
            normalized_mant <= sum_mant[MANT_WIDTH-1:0];
        end else begin
            normalized_exp <= aligned_exp;
            normalized_mant <= sum_mant[MANT_WIDTH-1:0];
        end
    end

    // Step 5: Rounding
    // Implement rounding logic based on the rnd_mode input
    reg [MANT_WIDTH-1:0] rounded_mant;
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            rounded_mant <= 0;
        end else case (rnd_mode)
            ROUND_NEAREST: begin
                if (sum_mant[MANT_WIDTH]) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
            ROUND_TOWARD_ZERO: begin
                rounded_mant <= normalized_mant;
            end
            ROUND_TOWARD_PLUS_INF: begin
                if (sum_mant[MANT_WIDTH]) begin
                    rounded_mant <= normalized_mant + 1;
                end else begin
                    rounded_mant <= normalized_mant;
                end
            end
            ROUND_TOWARD_MINUS_INF: begin
                if (sum_mant[MANT_WIDTH]) begin
                    rounded_mant <= normalized_mant;
                end else begin
                    rounded_mant <= normalized_mant - 1;
                end
            end
        endcase
    end

    // Step 6: Exception Handling
    // Detect and handle exceptional cases such as overflow, underflow, and invalid operations
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            exception_flags <= 0;
        end else if (normalized_exp == {EXP_WIDTH{1'b1}}) begin
            // Overflow
            exception_flags <= EXCEPTION_OVERFLOW;
        end else if (normalized_exp == 0) begin
            // Underflow
            exception_flags <= EXCEPTION_UNDERFLOW;
        end else if (a_sign == 1'b1 && b_sign == 1'b0) begin
            // Invalid operation
            exception_flags <= EXCEPTION_INVALID_OPERATION;
        end else begin
            exception_flags <= 0;
        end
    end

    // Step 7: Result Assembly
    // Combine the sign, exponent, and significand to form the final result
    always @(posedge clk or negedge rst) begin
        if (~rst) begin
            sum <= 0;
        end else begin
            sum <= {a_sign, normalized_exp, rounded_mant};
        end
    end

    // Step 8: Pipelining or Combinational Logic
    // Implement the design as either a combinational circuit or a pipelined/sequential circuit
    // This implementation uses a sequential circuit with a clock signal and reset signal

    // Step 9: Parameterization
    // Use parameters (WIDTH, EXP_WIDTH, MANT_WIDTH) to make the design flexible and support different floating point formats
    // This implementation uses parameterized widths for the exponent and significand fields

    // Step 10: Testing and Verification
    // Develop a testbench to verify the correctness of the floating point adder module
    // This implementation does not include a testbench

endmodule