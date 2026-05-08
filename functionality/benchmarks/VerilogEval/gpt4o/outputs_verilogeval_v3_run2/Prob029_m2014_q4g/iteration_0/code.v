module TopModule (
    input in1,    // Input 1 for the XNOR gate
    input in2,    // Input 2 for the XNOR gate
    input in3,    // Input for the XOR gate
    output out    // Output of the XOR gate
);

    // Step 2: Internal Wire Declaration
    wire xnor_result;  // Wire to hold the result of the XNOR operation

    // Step 3: XNOR Gate Implementation
    assign xnor_result = ~(in1 ^ in2);  // Implementing XNOR operation using bitwise NOT and XOR

    // Step 4: XOR Gate Implementation
    assign out = xnor_result ^ in3;  // Implementing XOR operation

    // Step 5: Output Assignment is combined with Step 4 in the XOR gate implementation

endmodule