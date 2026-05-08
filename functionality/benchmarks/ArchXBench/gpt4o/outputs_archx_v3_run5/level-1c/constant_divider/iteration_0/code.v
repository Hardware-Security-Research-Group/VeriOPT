module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,    // Precomputed multiplier
    parameter SHIFT_CONST = 16     // Precomputed shift amount
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

    // Step 2: Perform multiplication
    // Multiply the input numerator by the precomputed MUL_CONST
    wire [2*WIDTH-1:0] product;  // Resulting product will be wider than WIDTH
    assign product = numerator * MUL_CONST;

    // Step 3: Perform right shift
    // Shift the product right by SHIFT_CONST to approximate division
    wire [WIDTH-1:0] shifted_product;
    assign shifted_product = product >> SHIFT_CONST;

    // Step 4: (Optional) Implement rounding logic if needed here
    // For this implementation, we'll omit rounding for simplicity

    // Step 5: Assign shifted product to quotient
    // Output the shifted product as the final quotient
    assign quotient = shifted_product;

endmodule