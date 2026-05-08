// Step 1.1: Define the module name and ports
// Step 1.2: Define the input and output port sizes (in is 8 bits, parity is 1 bit)
module TopModule(
    input [7:0] in,  // 8-bit input
    output parity   // 1-bit output
);

// Step 2.1: Determine the parity calculation method (even parity, XOR of all 8 data bits)
// Step 2.2: Decide on the bitwise XOR operation to calculate the parity bit
// Step 3.1: Declare a wire or reg to store the result of the XOR operation
// Step 3.2: Write the Verilog code for the XOR operation using the ^ operator
// Step 4.1: Assign the result of the XOR operation to the output port 'parity'
// Implementation of the parity calculation using XOR operation
assign parity = ^in;  // XOR of all 8 bits of the input

endmodule