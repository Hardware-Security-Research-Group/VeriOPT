module TopModule(
    input in1,
    input in2,
    input in3,
    output out
);

    // Step 2: Internal Wire Declaration
    // Declare an internal wire to connect the output of the XNOR gate to the input of the XOR gate.
    wire xnor_out;

    // Step 3: XNOR Gate Implementation
    // Implement XNOR gate using Verilog XNOR operator (~^)
    // XNOR operation between in1 and in2.
    assign xnor_out = in1 ~^ in2;

    // Step 4: XOR Gate Implementation
    // Implement XOR gate using Verilog XOR operator (^)
    // XOR operation between xnor_out and in3.
    assign out = xnor_out ^ in3;

endmodule