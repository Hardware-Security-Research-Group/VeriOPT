// Implementation Step 1: Module Declaration
module TopModule(
    input in1, 
    input in2, 
    input in3, 
    output out
);

// Implementation Step 2: XNOR Gate Implementation
// Use the XOR operator (^) and the NOT operator (!) to implement the XNOR functionality
wire xnor_out;
assign xnor_out = ~(in1 ^ in2); // XNOR of in1 and in2

// Implementation Step 3: XOR Gate Implementation
// Use the XOR operator (^) to implement the XOR functionality
wire xor_out;
assign xor_out = xnor_out ^ in3; // XOR of XNOR output and in3

// Implementation Step 4: Output Assignment
// Assign the output of the XOR gate to the out port
assign out = xor_out;

endmodule