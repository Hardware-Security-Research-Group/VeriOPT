// Constant Divider Module
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,     // Precomputed for 2^16 / 10
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output reg [WIDTH-1:0] quotient // Fix 1: Changed output type from wire to reg
);
// Product register
reg [WIDTH*2-1:0] product;

// Combinational logic to calculate the quotient
always @(*) begin
    // Calculate the product of the numerator and the precomputed multiplier
    product = numerator * MUL_CONST; // Step 2: Calculate the product
    // Shift the product to the right by the specified shift amount
    quotient = product >> SHIFT_CONST; // Step 3: Shift the product to the right
end
endmodule