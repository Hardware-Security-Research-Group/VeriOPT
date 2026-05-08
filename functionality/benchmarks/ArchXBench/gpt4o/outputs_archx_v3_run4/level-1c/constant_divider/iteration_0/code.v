`timescale 1ns/1ns

// Module: const_div
// This module performs a division by a constant using multiplication by a precomputed reciprocal.

module const_div #(
    parameter WIDTH = 16,       // Bit-width of input and output
    parameter DIVISOR = 10,     // Constant divisor (provided for reference, not used in logic)
    parameter MUL_CONST = 6554, // Precomputed multiplier (floor(2^k / D))
    parameter SHIFT_CONST = 16  // Right shift after multiplication
) (
    input  [WIDTH-1:0] numerator, // Numerator input
    output [WIDTH-1:0] quotient   // Quotient output (integer division)
);

    // Step 2: Perform Multiplication
    // Intermediate wire to hold the result of multiplication
    wire [2*WIDTH-1:0] mult_result;
    assign mult_result = numerator * MUL_CONST; // Multiply numerator by precomputed constant

    // Step 3: Right Shift Operation
    // Perform right shift on the multiplication result to approximate division
    wire [WIDTH-1:0] shifted_result;
    assign shifted_result = mult_result >> SHIFT_CONST; // Right shift to scale down to final quotient

    // Step 4: Assign Output
    // Assign the shifted result to the quotient output
    assign quotient = shifted_result; // Output the final quotient result

endmodule