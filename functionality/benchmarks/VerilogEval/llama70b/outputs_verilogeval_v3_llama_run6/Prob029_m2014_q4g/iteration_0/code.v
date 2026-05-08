// Step 1: Declare the module
module TopModule(
    input  in1, 
    input  in2, 
    input  in3, 
    output out
);

// Step 2: Implement the XNOR gate
// Create a wire to store the output of the XNOR gate
wire xnor_out;
// Use a logical expression to implement the XNOR operation between in1 and in2
assign xnor_out = ~(in1 ^ in2); // XNOR is equivalent to NOT XOR

// Step 3: Implement the XOR gate
// Use the output of the XNOR gate as one of the inputs to the XOR gate
// Use in3 as the second input to the XOR gate
// Assign the output of the XOR gate to the out port
assign out = xnor_out ^ in3;

endmodule