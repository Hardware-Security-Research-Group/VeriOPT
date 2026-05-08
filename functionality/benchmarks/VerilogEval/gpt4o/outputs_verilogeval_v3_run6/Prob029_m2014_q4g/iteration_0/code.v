module TopModule (
    input  in1,  // Step 1: Define input port in1
    input  in2,  // Step 1: Define input port in2
    input  in3,  // Step 1: Define input port in3
    output out   // Step 1: Define output port out
);

    // Step 2: Declare internal wire to connect XNOR output to XOR input
    wire xnor_out;

    // Step 3: Implement XNOR gate
    // The output of the XNOR gate is connected to the internal wire xnor_out
    assign xnor_out = ~(in1 ^ in2);

    // Step 4: Implement XOR gate
    // The XOR gate takes the xnor_out and in3 as inputs, and its output is connected to out
    assign out = xnor_out ^ in3;

    // Step 5: End the module
endmodule