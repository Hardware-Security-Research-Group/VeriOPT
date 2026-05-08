`timescale 1ns/1ns

// Module Declaration
module const_div #(
    parameter WIDTH = 16,       // Bit-width of the input and output
    parameter DIVISOR = 10,     // Constant divisor
    parameter MUL_CONST = 6554, // Precomputed multiplier (e.g., floor(2^16 / 10))
    parameter SHIFT_CONST = 16  // Right shift after multiplication
)(
    input  [WIDTH-1:0] numerator, // Numerator input
    output [WIDTH-1:0] quotient   // Quotient output (integer division)
);

    // Step 2: Declare wire for storing the product of multiplication
    wire [2*WIDTH-1:0] product; // Using 2*WIDTH to accommodate the product

    // Step 2: Perform multiplication of numerator by precomputed MUL_CONST
    assign product = numerator * MUL_CONST;

    // Step 3: Perform right shifting of product to approximate division
    // Step 4: Assign the shifted result to the output quotient
    assign quotient = product >> SHIFT_CONST;

endmodule