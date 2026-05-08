// Module: const_div
// This module performs division by a constant using multiplication by a precomputed reciprocal
// followed by bit-shifting to obtain the quotient.

module const_div #(
    parameter WIDTH = 16,          // Bit-width of input and output
    parameter DIVISOR = 10,        // Constant divisor
    parameter MUL_CONST = 6554,    // Precomputed multiplier (floor(2^k / DIVISOR))
    parameter SHIFT_CONST = 16     // Right shift value after multiplication
) (
    input  [WIDTH-1:0] numerator,  // Numerator input
    output [WIDTH-1:0] quotient    // Quotient output (integer division)
);

    // Step 3: Intermediate Multiplication
    // Result stored in a larger bit-width to accommodate multiplication result
    wire [2*WIDTH-1:0] mult_result;
    assign mult_result = numerator * MUL_CONST; // Multiply numerator by precomputed constant

    // Step 4: Apply Right Shift
    // Perform right shift on the multiplication result to get the quotient
    wire [WIDTH-1:0] shifted_result;
    assign shifted_result = mult_result >> SHIFT_CONST; // Right shift by the shift constant

    // Step 5: Assign Quotient
    // Assign the shifted result to the output
    assign quotient = shifted_result; // Final quotient value

endmodule