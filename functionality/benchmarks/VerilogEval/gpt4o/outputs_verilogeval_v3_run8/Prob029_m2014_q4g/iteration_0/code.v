module TopModule (
    input in1,   // Step 1: Declare input port in1
    input in2,   // Step 1: Declare input port in2
    input in3,   // Step 1: Declare input port in3
    output out   // Step 1: Declare output port out
);

    // Step 2: Declare an internal wire to hold the intermediate result of the XNOR operation
    wire xnor_out;

    // Step 3: Implement a two-input XNOR gate using the inputs in1 and in2
    assign xnor_out = ~(in1 ^ in2); // XNOR operation

    // Step 4: Implement a two-input XOR gate, using xnor_out and in3 as inputs
    assign out = xnor_out ^ in3; // XOR operation

    // Step 5: The output of the XOR gate is directly assigned to the output port 'out'

endmodule