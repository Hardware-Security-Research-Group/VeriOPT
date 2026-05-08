// Step 1: Define the Module Interface
module TopModule(
    input  in1, 
    input  in2, 
    input  in3, 
    output out
);

// Step 2: Implement the XNOR Gate
// The XNOR gate will have two inputs: in1 and in2
wire xnor_out; // Declare a wire to hold the output of the XNOR gate
assign xnor_out = ~(in1 ^ in2); // Implement the XNOR gate using the XOR operator

// Step 3: Implement the XOR Gate
// The XOR gate will have two inputs: the output of the XNOR gate and in3
assign out = xnor_out ^ in3; // Implement the XOR gate and assign the output to out

// No need for Step 4 and 5 as they are already implemented in the above steps

endmodule