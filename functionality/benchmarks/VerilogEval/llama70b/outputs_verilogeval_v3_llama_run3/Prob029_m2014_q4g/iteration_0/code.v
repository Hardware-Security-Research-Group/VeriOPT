// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input in1,  // input port in1
    input in2,  // input port in2
    input in3,  // input port in3
    output out  // output port out
);

// Step 2: Implement the XNOR gate
// Use the XNOR operator (~^) to implement the XNOR gate
// Connect the inputs of the XNOR gate to in1 and in2
// Store the output of the XNOR gate in a temporary wire
wire xnor_out;  // temporary wire to store the output of the XNOR gate
assign xnor_out = ~(in1 ^ in2);  // implement the XNOR gate

// Step 3: Implement the XOR gate
// Use the XOR operator (^) to implement the XOR gate
// Connect the first input of the XOR gate to the output of the XNOR gate (temporary wire)
// Connect the second input of the XOR gate to in3
// Store the output of the XOR gate in the output port out
// Step 4: Combine the XNOR and XOR gates
// Use the temporary wire from the XNOR gate as the input to the XOR gate
// Assign the output of the XOR gate to the output port out
assign out = xnor_out ^ in3;  // implement the XOR gate and assign the output to out

endmodule