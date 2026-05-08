// Step 1: Module Declaration
module TopModule(
    input [3:0] in,  // 4-bit input port
    output out_and,  // output of 4-input AND gate
    output out_or,   // output of 4-input OR gate
    output out_xor   // output of 4-input XOR gate
);

// Step 2: Combinational Logic Implementation
// Implement the 4-input AND gate
wire and_temp;
assign and_temp = in[3] & in[2] & in[1] & in[0];  // Using logical AND operator

// Implement the 4-input OR gate
wire or_temp;
assign or_temp = in[3] | in[2] | in[1] | in[0];  // Using bitwise OR operator

// Implement the 4-input XOR gate
wire xor_temp;
assign xor_temp = in[3] ^ in[2] ^ in[1] ^ in[0];  // Using bitwise XOR operator

// Step 3: Output Assignments
// Assign the result of the 4-input AND gate to the output port out_and
assign out_and = and_temp;

// Assign the result of the 4-input OR gate to the output port out_or
assign out_or = or_temp;

// Assign the result of the 4-input XOR gate to the output port out_xor
assign out_xor = xor_temp;

endmodule