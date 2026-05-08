module TopModule (
    input [7:0] in,  // Step 1: Declare the module and define the 8-bit input port 'in'
    output parity    // Step 1: Define the output port 'parity' for the parity bit
);

// Step 2 and 3: Compute Even Parity and Assign the Parity Bit
// Use a continuous assignment statement to compute the parity bit as the XOR of all 8 bits of 'in'
assign parity = ^in; // The ^ operator performs a bitwise XOR across the entire vector, resulting in even parity

endmodule // Step 4: End the module definition