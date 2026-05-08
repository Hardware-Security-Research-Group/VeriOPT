module TopModule(
    input in1,      // Step 1: Declare input port in1
    input in2,      // Step 1: Declare input port in2
    input in3,      // Step 1: Declare input port in3
    output out      // Step 1: Declare output port out
);

    // Step 2: Declare an internal wire to connect the XNOR gate to the XOR gate
    wire xnor_out;

    // Step 3: Implement XNOR gate
    // Connect inputs in1 and in2 to the XNOR gate, and assign the output to xnor_out
    assign xnor_out = ~(in1 ^ in2);

    // Step 4: Implement XOR gate
    // Connect the output of the XNOR gate (xnor_out) and input in3 to the XOR gate
    // Assign the output to out
    assign out = xnor_out ^ in3;

endmodule