module TopModule (
    input in1,
    input in2,
    input in3,
    output out
);

// Step 2: Declare Internal Wires
wire xnor_out;

// Step 3: Implement the XNOR Gate
// A two-input XNOR gate with inputs in1 and in2
assign xnor_out = ~(in1 ^ in2);

// Step 4: Implement the XOR Gate
// A two-input XOR gate with inputs xnor_out and in3
assign out = xnor_out ^ in3;

endmodule