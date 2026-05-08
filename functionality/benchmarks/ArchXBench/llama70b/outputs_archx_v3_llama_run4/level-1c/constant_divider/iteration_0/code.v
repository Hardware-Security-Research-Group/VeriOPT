// Define the multiplier module
module multiplier #(
    parameter WIDTH = 16
) (
    input  [WIDTH-1:0] a,
    input  [WIDTH-1:0] b,
    output [WIDTH*2-1:0] result
);
    // Step 1: Implement the multiplication logic inside the multiplier module
    // Multiply the input a and b
    assign result = a * b;
endmodule

// Define the constant divider via multiplication module
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,     // e.g., for 2^16 / 10
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient,
    input clk,
    input rst_n
);

    // Step 1: Define the module and parameters
    // This step is already implemented by the module definition above

    // Step 2: Calculate the multiplier and shift constants
    // Note: These values are already provided in the problem statement, but we can add a comment to verify the calculation
    // MUL_CONST = floor(2^SHIFT_CONST / DIVISOR) = floor(2^16 / 10) = 6554
    // SHIFT_CONST = 16 (given in the problem statement)

    // Step 3: Implement the multiplication logic
    // Multiply the input numerator with the precomputed MUL_CONST
    wire [WIDTH*2-1:0] multiplication_result;
    multiplier #(.WIDTH(WIDTH)) mult_inst (
        .a(numerator),
        .b(MUL_CONST),
        .result(multiplication_result)
    );

    // Step 4: Implement the shifting logic
    // Right shift the result of the multiplication by SHIFT_CONST bits
    wire [WIDTH*2-1:0] shifted_result;
    assign shifted_result = multiplication_result >> SHIFT_CONST;

    // Step 5: Implement the rounding logic
    // Since the division is integer division, the result of the shifting logic should be rounded down to the nearest integer
    // This can be achieved by simply truncating the result of the shifting logic
    wire [WIDTH-1:0] quotient_truncated;
    assign quotient_truncated = shifted_result[WIDTH-1:0];

    // Step 6: Assign the quotient output
    // Assign the result of the rounding logic to the output port quotient
    reg [WIDTH-1:0] quotient_reg;
    assign quotient = quotient_reg;

    // Step 7: Optional pipelining
    // Add a register to store the result of the multiplication and shifting logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset the quotient register
            quotient_reg <= 0;
        end else begin
            // Update the quotient register
            quotient_reg <= quotient_truncated;
        end
    end

    // Check for overflow and underflow conditions
    // In this case, we assume that the input numerator is always within the range of the WIDTH parameter
    // If the input numerator is outside this range, the result may be incorrect
    always @(posedge clk) begin
        if (numerator >= (1 << WIDTH)) begin
            // Handle overflow condition
            $display("Overflow condition detected");
        end
        if (numerator < 0) begin
            // Handle underflow condition
            $display("Underflow condition detected");
        end
    end

endmodule