// Step 1: Module Declaration
module TopModule (
    input [3:0] in,        // Step 2a: Define a 4-bit input port named 'in'
    output out_and,        // Step 2b: Define a 1-bit output port named 'out_and'
    output out_or,         // Step 2b: Define a 1-bit output port named 'out_or'
    output out_xor         // Step 2b: Define a 1-bit output port named 'out_xor'
);

// Step 3: Logic Implementation

// Step 3a: Implement a 4-input AND operation and assign to 'out_and'
assign out_and = in[0] & in[1] & in[2] & in[3];

// Step 3b: Implement a 4-input OR operation and assign to 'out_or'
assign out_or = in[0] | in[1] | in[2] | in[3];

// Step 3c: Implement a 4-input XOR operation and assign to 'out_xor'
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3];

// Step 4: End Module
endmodule