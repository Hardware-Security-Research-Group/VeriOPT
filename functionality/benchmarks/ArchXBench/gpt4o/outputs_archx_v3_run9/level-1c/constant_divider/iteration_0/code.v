// Verilog implementation of constant divider via multiplication

module const_div #(
    parameter WIDTH = 16,             // Bit-width of input
    parameter DIVISOR = 10,           // Constant divisor (not used directly in the implementation)
    parameter MUL_CONST = 6554,       // Precomputed multiplier (i.e., floor(2^SHIFT_CONST / DIVISOR))
    parameter SHIFT_CONST = 16        // Right shift amount after multiplication
) (
    input  [WIDTH-1:0] numerator,     // Numerator input
    output [WIDTH-1:0] quotient       // Quotient output (integer division result)
);

    // Step 3: Internal Signals
    // Declare an internal signal to hold the intermediate multiplication result.
    // The width is 2*WIDTH to hold the complete product.
    reg [2*WIDTH-1:0] product;

    // Step 4: Multiplication
    // Compute the product of 'numerator' and 'MUL_CONST'.
    always @(*) begin
        product = numerator * MUL_CONST; // Perform multiplication operation.
    end

    // Step 5: Bit Shifting
    // Right-shift the 'product' by 'SHIFT_CONST' bits.
    wire [WIDTH-1:0] shifted_product;
    assign shifted_product = product[2*WIDTH-1:SHIFT_CONST]; // Right shift to obtain quotient.

    // Step 6: Assign Quotient
    // Assign the shifted result to the 'quotient' output.
    assign quotient = shifted_product;

endmodule