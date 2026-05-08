// Step 1: Declare the module
module TopModule(
    input in1, 
    input in2, 
    input in3, 
    output out
);

// Step 2: Implement the XNOR gate
// The XNOR gate will produce an output when both inputs are the same (either both 0 or both 1)
wire xnor_out; // declare a wire for the XNOR output
assign xnor_out = ~(in1 ^ in2); // implement the XNOR gate using the XOR operator (^) and NOT operator (~)

// Step 3: Implement the XOR gate
// One input of the XOR gate should be connected to the output of the XNOR gate
// The second input of the XOR gate should be connected to 'in3'
// The output of the XOR gate should be connected to 'out'
assign out = xnor_out ^ in3; // implement the XOR gate using the XOR operator (^)

endmodule