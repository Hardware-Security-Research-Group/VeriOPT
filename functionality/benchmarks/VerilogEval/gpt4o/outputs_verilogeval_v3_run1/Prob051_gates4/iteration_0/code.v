// Step 1: Declare the Module
module TopModule(
    input [3:0] in,       // 4-bit input
    output out_and,       // Output for 4-input AND gate
    output out_or,        // Output for 4-input OR gate
    output out_xor        // Output for 4-input XOR gate
);

// Step 2: Implement the AND Operation
// Perform 4-input AND operation on 'in' and assign to 'out_and'
assign out_and = in[3] & in[2] & in[1] & in[0];

// Step 3: Implement the OR Operation
// Perform 4-input OR operation on 'in' and assign to 'out_or'
assign out_or = in[3] | in[2] | in[1] | in[0];

// Step 4: Implement the XOR Operation
// Perform 4-input XOR operation on 'in' and assign to 'out_xor'
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

// Step 5: End the Module
endmodule