module TopModule (
    input [3:0] in,      // Step 2: Define the 4-bit wide input port
    output out_and,      // Step 2: Define the 1-bit output port for AND operation
    output out_or,       // Step 2: Define the 1-bit output port for OR operation
    output out_xor       // Step 2: Define the 1-bit output port for XOR operation
);

// Step 3: Implement the logic for the 4-input AND gate
assign out_and = in[0] & in[1] & in[2] & in[3];

// Step 3: Implement the logic for the 4-input OR gate
assign out_or = in[0] | in[1] | in[2] | in[3];

// Step 3: Implement the logic for the 4-input XOR gate
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3];

endmodule // Step 4: End of module