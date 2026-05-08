module TopModule(
    input in1,    // Step 1: Declare input port in1
    input in2,    // Step 1: Declare input port in2
    input in3,    // Step 1: Declare input port in3
    output out    // Step 1: Declare output port out
);

// Step 2: Declare internal wire to hold XNOR result
wire xnor_result;

// Step 3: Implement the XNOR gate
assign xnor_result = ~(in1 ^ in2); // XNOR operation

// Step 4: Implement the XOR gate
assign out = xnor_result ^ in3; // XOR operation with xnor_result and in3

// Step 5: End module (implicitly done by ending code block)

endmodule