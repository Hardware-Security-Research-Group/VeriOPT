module TopModule(
    input  [2:0] vec, // Step 1: Declare the input port vec as a 3-bit input
    output [2:0] outv, // Step 1: Declare the output port outv as a 3-bit output
    output o2, // Step 1: Declare the output port o2 as a 1-bit output
    output o1, // Step 1: Declare the output port o1 as a 1-bit output
    output o0  // Step 1: Declare the output port o0 as a 1-bit output
);

// Step 2: Assign the input vector to the output vector outv
assign outv = vec; // Assign the input vector vec to the output vector outv

// Step 3: Split the input vector into separate 1-bit outputs
assign o0 = vec[0]; // Assign vec[0] to o0
assign o1 = vec[1]; // Assign vec[1] to o1
assign o2 = vec[2]; // Assign vec[2] to o2

// No need for an always block in this case, as the outputs only depend on the input vector

endmodule