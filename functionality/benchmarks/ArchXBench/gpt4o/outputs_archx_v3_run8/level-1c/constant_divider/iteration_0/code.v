module const_div #(
    parameter WIDTH = 16,        // Bit-width of input and output
    parameter DIVISOR = 10,      // Constant divisor
    parameter MUL_CONST = 6554,  // Precomputed multiplier (floor(2^16 / 10))
    parameter SHIFT_CONST = 16   // Right shift after multiplication
) (
    input  [WIDTH-1:0] numerator, // Numerator input
    output [WIDTH-1:0] quotient   // Quotient output (integer division)
);

    // Step 2: Multiplication
    // Declare a wire to hold the intermediate multiplication result
    wire [2*WIDTH-1:0] mul_result;

    // Perform multiplication of numerator with the precomputed MUL_CONST
    assign mul_result = numerator * MUL_CONST;

    // Step 3: Bitwise Shift
    // Declare a wire to hold the result after right shifting
    wire [WIDTH-1:0] shift_result;

    // Perform right shift on the multiplication result by SHIFT_CONST
    assign shift_result = mul_result >> SHIFT_CONST;

    // Step 4: Assign Output
    // Assign the shifted result to the quotient output
    assign quotient = shift_result;

endmodule