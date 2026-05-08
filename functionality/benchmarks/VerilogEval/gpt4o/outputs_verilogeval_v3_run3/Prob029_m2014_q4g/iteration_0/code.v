module TopModule (
    input  in1,   // Step 1: Declare input ports
    input  in2,
    input  in3,
    output out    // Step 1: Declare output port
);

// Step 2: Implement the XNOR operation
wire xnor_result;  // Intermediate wire to hold XNOR result
assign xnor_result = ~(in1 ^ in2);  // XNOR operation on in1 and in2

// Step 3: Implement the XOR operation
assign out = xnor_result ^ in3;  // XOR operation between xnor_result and in3

// Step 4: Assign the result of the XOR operation to output
// (Already done in Step 3 with the assign statement above)

endmodule