// Step 1: Define the module with the name 'TopModule'
module TopModule(
    input [3:0] in, // Step 2: Declare the 4-bit input port
    output out_and, // Step 2: Declare the output for AND operation
    output out_or,  // Step 2: Declare the output for OR operation
    output out_xor  // Step 2: Declare the output for XOR operation
);

// Step 3: Implement the combinational logic

// Perform a 4-input AND operation
assign out_and = in[0] & in[1] & in[2] & in[3];

// Perform a 4-input OR operation
assign out_or = in[0] | in[1] | in[2] | in[3];

// Perform a 4-input XOR operation
assign out_xor = in[0] ^ in[1] ^ in[2] ^ in[3];

// Step 4: End the module
endmodule