module TopModule (
    input [3:0] in,       // 4-bit input
    output out_and,       // Output for 4-input AND gate
    output out_or,        // Output for 4-input OR gate
    output out_xor        // Output for 4-input XOR gate
);

// Step 2: Implement the AND gate
assign out_and = in[3] & in[2] & in[1] & in[0];  // 4-input AND gate

// Step 3: Implement the OR gate
assign out_or = in[3] | in[2] | in[1] | in[0];   // 4-input OR gate

// Step 4: Implement the XOR gate
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];  // 4-input XOR gate

// Step 5: Ensure combinational logic - No additional code required for this step

endmodule