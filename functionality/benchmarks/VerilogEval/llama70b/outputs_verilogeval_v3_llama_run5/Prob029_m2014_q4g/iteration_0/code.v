module TopModule(
    input in1,
    input in2,
    input in3,
    output out
);

// Step 1.1: Declare the input ports
// Step 1.2: Declare the output port (already done in the module declaration)

// Step 2.1: Implement the XNOR gate
wire xnor_out; // temporary wire to hold the output of the XNOR gate
// Step 2.2: Assign the output of the XNOR gate to the temporary wire
assign xnor_out = ~(in1 ^ in2); // using the property that a XNOR b = ~(a XOR b)

// Step 3.1: Implement the XOR gate
// Step 3.2: Assign the output of the XOR gate to the output port out
// Step 4.1: Use the temporary wire from the XNOR gate as an input to the XOR gate
// Step 4.2: Assign the output of the XOR gate to the output port out
assign out = xnor_out ^ in3; // using the XOR operator to implement the XOR gate

endmodule