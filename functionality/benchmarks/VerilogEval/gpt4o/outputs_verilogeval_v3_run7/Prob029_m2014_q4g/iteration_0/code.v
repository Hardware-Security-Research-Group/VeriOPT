module TopModule (
    input in1,   // Step 1: Define input port 'in1'
    input in2,   // Step 1: Define input port 'in2'
    input in3,   // Step 1: Define input port 'in3'
    output out   // Step 1: Define output port 'out'
);

    // Step 2: Declare a wire to hold the intermediate result of the XNOR operation
    wire xnor_result;

    // Step 2: Implement the XNOR operation with 'in1' and 'in2'
    assign xnor_result = ~(in1 ^ in2); // XNOR gate: ~(in1 ^ in2)

    // Step 3: Implement the XOR operation with 'xnor_result' and 'in3'
    assign out = xnor_result ^ in3; // XOR gate: xnor_result ^ in3

endmodule