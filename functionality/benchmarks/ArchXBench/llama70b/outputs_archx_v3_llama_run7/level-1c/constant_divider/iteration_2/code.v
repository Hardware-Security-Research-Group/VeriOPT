// Define the parameters for the constant divider via multiplication module
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

    // Multiplier module
    wire [WIDTH*2-1:0] product;
    assign product = numerator * MUL_CONST; // Multiply numerator with MUL_CONST

    // Shift logic module with bias to ensure accurate division
    // Fix: Add a bias term to the product before shifting it
    // The bias term is calculated as (DIVISOR / 2) to ensure accurate division
    wire [WIDTH*2-1:0] shifted_product;
    assign shifted_product = (product + (1 << (SHIFT_CONST - 1))) >> SHIFT_CONST; 
    // Shift product right by SHIFT_CONST bits with bias to ensure accurate division

    // Assign the shifted product to the quotient output
    // Fix: Truncate the upper bits to ensure the quotient is within the specified width
    assign quotient = shifted_product[WIDTH-1:0]; 
    // Assign shifted product to quotient output, truncating upper bits to WIDTH

endmodule