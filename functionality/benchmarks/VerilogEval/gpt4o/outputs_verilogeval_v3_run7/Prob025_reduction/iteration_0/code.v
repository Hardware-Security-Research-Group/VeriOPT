// Module Declaration: Define the module TopModule with the specified input and output ports.
module TopModule(
    input [7:0] in,   // Input port: 8-bit vector
    output parity     // Output port: 1-bit parity
);

// Parity Calculation: 
// Calculate the even parity by performing a reduction XOR operation on the input vector 'in'.
// The reduction XOR operator (^) will XOR all bits of the vector together.
assign parity = ^in; // Output Assignment: Assign the result of the parity calculation to 'parity'.

endmodule