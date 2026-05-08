// Step 1: Declare the module TopModule with the specified interface
module TopModule (
    input [7:0] in, // 8-bit input port
    output parity // 1-bit output port
);

// Step 2: Compute the parity bit by performing an XOR operation on all 8 bits of the input in
// We can use the ^ operator and the reduction operator (^) to compute the parity bit
// The reduction operator (^) performs a bitwise XOR operation on all the bits of the input
assign parity = ^in; // Compute the parity bit using the XOR reduction operator

// Step 3: Assign the computed parity bit to the output port parity
// This is already done in the previous step using the assign statement

// Step 4: Ensure that the module does not use any clock or reset signals
// This is already ensured since we are not using any clock or reset signals in the module

// Step 5: Ensure that the module does not use any internal registers or wires
// This is already ensured since we are not using any internal registers or wires in the module

endmodule