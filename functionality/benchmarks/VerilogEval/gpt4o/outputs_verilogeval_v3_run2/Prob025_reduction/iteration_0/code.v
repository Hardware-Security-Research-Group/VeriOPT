// Step 1: Declare the module TopModule with the specified input and output ports.
module TopModule (
    input [7:0] in,    // Step 2: Define the input port 'in' as an 8-bit vector.
    output parity      // Step 2: Define the output port 'parity' as a 1-bit signal.
);

// Step 3: Compute Even Parity
// Use XOR operation to compute the parity bit. The parity bit is the XOR of all 8 bits of the input.
assign parity = in[0] ^ in[1] ^ in[2] ^ in[3] ^ in[4] ^ in[5] ^ in[6] ^ in[7];

// Step 4: The result of the XOR operation is directly assigned to the 'parity' output.

endmodule