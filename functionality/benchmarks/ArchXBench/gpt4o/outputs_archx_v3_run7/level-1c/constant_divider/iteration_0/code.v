module const_div #(
    parameter WIDTH = 16,             // Bit-width of input and output
    parameter DIVISOR = 10,           // Constant divisor
    parameter MUL_CONST = 6554,       // Precomputed multiplier for approximation of 2^16 / 10
    parameter SHIFT_CONST = 16        // Number of bits to shift after multiplication
) (
    input  [WIDTH-1:0] numerator,     // Numerator input
    output [WIDTH-1:0] quotient       // Quotient output
);

    // Step 2: Multiplication
    // Declare a wire to hold the product of numerator and MUL_CONST
    wire [2*WIDTH-1:0] product;       // Double width to accommodate the full product
    assign product = numerator * MUL_CONST; // Perform multiplication

    // Step 3: Bit Shifting
    // Right shift the product by SHIFT_CONST bits to divide by 2^k
    assign quotient = product >> SHIFT_CONST; // Assign the shifted result to quotient

endmodule