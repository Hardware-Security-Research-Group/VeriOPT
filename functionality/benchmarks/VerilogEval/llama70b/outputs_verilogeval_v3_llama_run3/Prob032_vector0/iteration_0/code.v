module TopModule(
    input [2:0] vec, // 3-bit input vector
    output [2:0] outv, // 3-bit output vector
    output o2, // 1-bit output
    output o1, // 1-bit output
    output o0  // 1-bit output
);

// Step 1: Declare the module TopModule with the given interface
// (already done above)

// Step 2: Assign the input vector to the output vector outv
// Using a simple assignment statement to assign the input vector vec to the output vector outv
assign outv = vec; // assign input vector to output vector

// Step 3: Split the input vector into three separate 1-bit outputs
// Using bit-wise assignments to assign each bit of the input vector vec to the corresponding output o2, o1, o0
// Using the indexing operator [] to access each bit of the input vector vec
assign o2 = vec[2]; // assign bit 2 of input vector to output o2
assign o1 = vec[1]; // assign bit 1 of input vector to output o1
assign o0 = vec[0]; // assign bit 0 of input vector to output o0

// Step 4: Combine the assignments into a single module
// No additional code needed, as all assignments are already made in the previous steps

endmodule