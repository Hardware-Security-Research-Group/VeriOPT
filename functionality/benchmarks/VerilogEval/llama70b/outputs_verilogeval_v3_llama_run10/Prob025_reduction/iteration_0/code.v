// Step 1: Define the module interface
module TopModule(
    input [7:0] in,  // 8-bit input vector
    output parity     // 1-bit output signal
);

// Step 2: Compute the parity bit
// Use the XOR operator to compute the parity bit
// The parity bit is the XOR of all 8 bits of the input 'in'
wire p1, p2, p3, p4, p5, p6, p7;
assign p1 = in[0] ^ in[1];  // XOR of first two bits
assign p2 = p1 ^ in[2];     // XOR of result and third bit
assign p3 = p2 ^ in[3];     // XOR of result and fourth bit
assign p4 = p3 ^ in[4];     // XOR of result and fifth bit
assign p5 = p4 ^ in[5];     // XOR of result and sixth bit
assign p6 = p5 ^ in[6];     // XOR of result and seventh bit
assign p7 = p6 ^ in[7];     // XOR of result and eighth bit

// Step 3: Assign the parity bit to the output
// Assign the computed parity bit to the output port 'parity'
assign parity = p7;  // Final parity bit

// No need for Step 4 as it's already implemented above

endmodule