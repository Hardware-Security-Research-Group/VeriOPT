// Step 1: Define the module and parameters
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,     // e.g., for 2^16 / 10
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

// Step 2: Calculate the product of the numerator and the precomputed multiplier
reg [WIDTH*2-1:0] product; // Twice the width to accommodate the product
always @(*) begin
    // Step 2: Multiply the numerator with the precomputed multiplier
    product = numerator * MUL_CONST;
end

// Step 3: Shift the product to the right by the specified shift amount
reg [WIDTH-1:0] shifted_product;
always @(*) begin
    // Step 3: Shift the product to the right by SHIFT_CONST bits
    shifted_product = product >> SHIFT_CONST;
end

// Step 4: Assign the quotient output
always @(*) begin
    // Step 4: Assign the shifted product to the quotient output
    quotient = shifted_product;
end

// Step 5: Handle any potential overflow or underflow
// Since the division result is truncated to an integer, we don't need to handle overflow/underflow in this case

// Step 6: Optimize the implementation for speed and area
// The current implementation uses a simple multiplier and shift logic, which should be sufficient for most cases

endmodule