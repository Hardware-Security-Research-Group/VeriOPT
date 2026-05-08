// Step 1: Declare the module and its ports
module TopModule(
    input  in1,
    input  in2,
    input  in3,
    output out
);

// Step 2: Implement the XNOR gate
// Use the XNOR operator (~^) to implement the two-input XNOR gate connected to in1 and in2
wire xnor_out; // temporary variable to store the output of the XNOR gate
assign xnor_out = ~(in1 ^ in2); // XNOR operation

// Step 3: Implement the XOR gate
// Use the XOR operator (^) to implement the two-input XOR gate connected to the output of the XNOR gate (xnor_out) and in3
assign out = xnor_out ^ in3; // XOR operation

// No need for Step 4: Combine the logic, as it's already done in the above steps

endmodule