// Step 1: Define the parameters for the constant divider via multiplication module
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

    // Step 2: Implement the multiplier module to multiply the numerator with MUL_CONST
    //         and produce the product
    wire [WIDTH*2-1:0] product;
    assign product = numerator * MUL_CONST; // Multiply numerator with MUL_CONST

    // Step 3: Implement the shift logic module to shift the product right by SHIFT_CONST bits
    wire [WIDTH*2-1:0] shifted_product;
    assign shifted_product = product >> SHIFT_CONST; // Shift product right by SHIFT_CONST bits

    // Step 4: Implement the rounding logic module to round the shifted product to the nearest integer
    //         In this case, we are simply truncating the lower bits
    wire [WIDTH-1:0] rounded_product;
    assign rounded_product = shifted_product[WIDTH*2-1:WIDTH]; // Truncate lower bits

    // Step 5: Assign the rounded product to the quotient output
    assign quotient = rounded_product; // Assign rounded product to quotient output

endmodule