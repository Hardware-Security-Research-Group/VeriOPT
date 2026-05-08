module TopModule (
    input in1,    // Input 1 for the XNOR gate
    input in2,    // Input 2 for the XNOR gate
    input in3,    // Input for the XOR gate
    output out    // Output of the XOR gate
);

    // Step 2: Internal Wire Declaration
    wire xnor_out; // Intermediate signal between XNOR and XOR gates

    // Step 3a: Implement the XNOR gate
    assign xnor_out = ~(in1 ^ in2); // XNOR operation on in1 and in2

    // Step 3b: Implement the XOR gate
    assign out = xnor_out ^ in3; // XOR operation with xnor_out and in3

endmodule