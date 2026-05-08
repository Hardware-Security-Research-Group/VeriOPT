// Step 1: Declare the module and its ports
module TopModule(
    input in1,
    input in2,
    input in3,
    output out
);

// Step 2: Implement the XNOR gate
// Create a logic statement to implement the XNOR operation between in1 and in2
wire xnor_out; // Declare a wire to hold the output of the XNOR gate
assign xnor_out = in1 == in2; // Implement XNOR using equality operator

// Step 3: Implement the XOR gate
// Create a logic statement to implement the XOR operation between the output of the XNOR gate and in3
// assign out = xnor_out ^ in3; // This can be used directly, but for clarity, we'll break it down

// Step 4: Assign the output of the XOR gate to the output port
// Assign the result of the XOR operation to the output port out
assign out = xnor_out ^ in3; // Implement XOR using bitwise XOR operator

// Step 5: Combine the logic statements
// The logic statements are already combined in the assign statements above

endmodule