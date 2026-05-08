module TopModule(
    input [2:0] vec, // Step 1: Declare the input port vec as a 3-bit input
    output [2:0] outv, // Step 1: Declare the output port outv as a 3-bit output
    output o2, // Step 1: Declare the output port o2 as a 1-bit output
    output o1, // Step 1: Declare the output port o1 as a 1-bit output
    output o0  // Step 1: Declare the output port o0 as a 1-bit output
);

// Step 1: Declare the module TopModule with the given interface
// This step involves declaring the module name, input ports, and output ports
// (already done in the module declaration)

// Step 1a: Declare the input port vec
// (already done in the module declaration)
// Step 1b: Declare the output ports outv, o2, o1, and o0
// (already done in the module declaration)

// Step 1c: Describe the purpose of the module
// The purpose of this module is to output the same vector as the input and split it into separate 1-bit outputs

// Step 2: Assign the input vector to the output vector outv
// This step is to ensure that the output vector outv is the same as the input vector vec
// Step 2a: Use an assignment statement to assign the input vector vec to the output vector outv
assign outv = vec; // Assign the input vector vec to the output vector outv

// Step 3: Split the input vector into separate 1-bit outputs
// This step is to assign each bit of the input vector vec to the corresponding output ports o0, o1, and o2
// Step 3a: Assign vec[0] to o0
assign o0 = vec[0]; // Assign the least significant bit (LSB) of vec to o0
// Step 3b: Assign vec[1] to o1
assign o1 = vec[1]; // Assign the middle bit of vec to o1
// Step 3c: Assign vec[2] to o2
assign o2 = vec[2]; // Assign the most significant bit (MSB) of vec to o2

// Step 4: Verify that the output ports are correctly connected
// This step is to ensure that the output ports outv, o2, o1, and o0 are correctly connected to the input port vec
// (already done in the previous steps)

endmodule