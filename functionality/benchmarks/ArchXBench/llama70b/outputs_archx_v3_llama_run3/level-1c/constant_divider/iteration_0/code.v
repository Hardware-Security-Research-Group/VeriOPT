// Step 1: Module Declaration and Parameter Definition
module const_div #(
    parameter WIDTH = 16,
    parameter DIVISOR = 10,
    parameter MUL_CONST = 6554,
    parameter SHIFT_CONST = 16
) (
    input  [WIDTH-1:0] numerator,
    output [WIDTH-1:0] quotient
);

// Step 2: Multiplier Instantiation
// Multiply the numerator with the precomputed multiplier (MUL_CONST)
wire [WIDTH*2-1:0] product;
assign product = numerator * MUL_CONST; // Perform multiplication

// Step 3: Shift Logic Implementation
// Right-shift the product by SHIFT_CONST bits
wire [WIDTH*2-1:0] shifted_product;
assign shifted_product = product >> SHIFT_CONST; // Perform right shift

// Step 4: Rounding and Quotient Generation
// Since we are performing integer division, we round down to the nearest integer
// This is done by taking the lower WIDTH bits of the shifted product
assign quotient = shifted_product[WIDTH-1:0]; // Assign quotient

// Step 5: Output Assignment
// The quotient is already assigned in the previous step

// Step 6: Optimization for Speed
// The implementation is already optimized for speed by using a single multiplier and shift operation

endmodule