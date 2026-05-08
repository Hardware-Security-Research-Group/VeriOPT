module const_div #(
    parameter WIDTH = 16,          // Bit-width of input
    parameter DIVISOR = 10,        // Constant divisor
    parameter MUL_CONST = 6554,    // Precomputed multiplier (floor(2^16 / 10))
    parameter SHIFT_CONST = 16     // Right shift after multiplication
) (
    input  [WIDTH-1:0] numerator,  // Numerator input
    output [WIDTH-1:0] quotient    // Quotient output (integer division)
);

    // Step 3: Declare intermediate signal to hold the result of the multiplication
    wire [2*WIDTH-1:0] product;

    // Step 4: Perform multiplication of numerator with the precomputed multiplier
    assign product = numerator * MUL_CONST;

    // Step 5 & 6: Perform bit-shift operation on the product and assign to quotient
    assign quotient = product >> SHIFT_CONST;

endmodule