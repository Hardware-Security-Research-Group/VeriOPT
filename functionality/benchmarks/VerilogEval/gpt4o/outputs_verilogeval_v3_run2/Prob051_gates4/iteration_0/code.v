// Step 1: Module Declaration
module TopModule(
    input [3:0] in,         // Step 2: Input Port Declaration - 4-bit input
    output out_and,         // Step 2: Output Port Declaration - 1-bit AND output
    output out_or,          // Step 2: Output Port Declaration - 1-bit OR output
    output out_xor          // Step 2: Output Port Declaration - 1-bit XOR output
);

// Step 3: Logic Implementation

// Implement 4-input AND gate
assign out_and = in[3] & in[2] & in[1] & in[0];

// Implement 4-input OR gate
assign out_or = in[3] | in[2] | in[1] | in[0];

// Implement 4-input XOR gate
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

// Step 4: End Module

endmodule