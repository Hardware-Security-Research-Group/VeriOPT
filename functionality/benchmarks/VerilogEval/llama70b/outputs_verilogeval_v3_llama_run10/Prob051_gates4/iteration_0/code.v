// Step 1: Module Declaration
module TopModule(
    input [3:0] in,  // 4-bit input
    output out_and,  // output of 4-input AND gate
    output out_or,   // output of 4-input OR gate
    output out_xor   // output of 4-input XOR gate
);

// Step 2: Combinational Logic
// Implement 4-input AND gate
// out_and is 1 only when all inputs are 1
wire and_temp;
assign and_temp = in[0] & in[1] & in[2] & in[3];

// Implement 4-input OR gate
// out_or is 1 if any of the inputs is 1
wire or_temp;
assign or_temp = in[0] | in[1] | in[2] | in[3];

// Implement 4-input XOR gate
// out_xor is 1 if an odd number of inputs are 1
wire xor_temp;
assign xor_temp = in[0] ^ in[1] ^ in[2] ^ in[3];

// Step 3: Assignment Statements
// Assign output values to corresponding output ports
assign out_and = and_temp;  // assign AND result to out_and
assign out_or = or_temp;    // assign OR result to out_or
assign out_xor = xor_temp;  // assign XOR result to out_xor

endmodule