// Module Declaration
module TopModule (
    input [3:0] in,        // Step 1: Declare the 4-bit input vector
    output out_and,        // Step 2: Declare the single-bit output for AND
    output out_or,         // Step 2: Declare the single-bit output for OR
    output out_xor         // Step 2: Declare the single-bit output for XOR
);

// Step 3: Combinational Logic Implementation
// Assign the result of a 4-input AND operation to out_and
assign out_and = in[3] & in[2] & in[1] & in[0];

// Assign the result of a 4-input OR operation to out_or
assign out_or = in[3] | in[2] | in[1] | in[0];

// Assign the result of a 4-input XOR operation to out_xor
assign out_xor = in[3] ^ in[2] ^ in[1] ^ in[0];

// Step 5: End Module
endmodule