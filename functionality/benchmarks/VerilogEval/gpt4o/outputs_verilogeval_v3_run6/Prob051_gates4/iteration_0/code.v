// Step 1: Module Declaration
module TopModule (
    input [3:0] in,      // Step 2: Define a 4-bit input vector
    output out_and,      // Step 2: Define the output for the AND gate
    output out_or,       // Step 2: Define the output for the OR gate
    output out_xor       // Step 2: Define the output for the XOR gate
);

// Step 3: Logic Implementation

// Implement the 4-input AND gate
assign out_and = in[3] & in[2] & in[1] & in[0];

// Implement the 4-input OR gate
assign out_or = in[3] | in[2] | in[1] | in[0];

// Implement the 4-input XOR gate
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

// Step 4: Endmodule
endmodule