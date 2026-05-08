module TopModule(
    input [2:0] vec, 
    output [2:0] outv, 
    output o2, 
    output o1, 
    output o0
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration above)

// Step 2: Assign the input vector to the output vector outv
// Use a simple assignment statement to assign the input vector vec to the output vector outv
assign outv = vec; // assign input vector to output vector

// Step 3: Split the input vector into separate 1-bit outputs
// Use bit-wise assignment statements to assign each bit of the input vector vec to the corresponding output ports o0, o1, and o2
assign o0 = vec[0]; // assign bit 0 of input vector to output o0
assign o1 = vec[1]; // assign bit 1 of input vector to output o1
assign o2 = vec[2]; // assign bit 2 of input vector to output o2

endmodule