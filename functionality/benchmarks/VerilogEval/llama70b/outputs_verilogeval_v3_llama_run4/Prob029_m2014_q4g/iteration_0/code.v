// Step 1: Declare the module and its ports
module TopModule(
    input  in1,
    input  in2,
    input  in3,
    output out
);

// Step 2: Implement the XNOR gate
// Use the logical operator for XNOR (~^) to implement the XNOR gate
// Connect the inputs of the XNOR gate to in1 and in2
// Store the output of the XNOR gate in a temporary variable (e.g., xnor_out)
wire xnor_out;
assign xnor_out = ~(in1 ^ in2); // XNOR implementation

// Step 3: Implement the XOR gate
// Use the logical operator for XOR (^) to implement the XOR gate
// Connect one input of the XOR gate to the output of the XNOR gate (xnor_out)
// Connect the second input of the XOR gate to in3
// Store the output of the XOR gate in the output port out
// Step 4: Combine the logic
// Combine the logic from steps 2 and 3 to create a single assign statement
assign out = xnor_out ^ in3; // XOR implementation and assignment to output

endmodule