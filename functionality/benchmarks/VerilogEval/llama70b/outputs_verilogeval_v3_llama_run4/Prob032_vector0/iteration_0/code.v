module TopModule(
    input [2:0] vec,  // input vector
    output [2:0] outv,  // output vector
    output o2,  // output bit 2
    output o1,  // output bit 1
    output o0   // output bit 0
);

// Step 1: Declare the module TopModule with the specified interface
// (Already done in the module declaration above)

// Step 2: Assign the input vector to the output vector outv
// Assign the input vector vec to the output vector outv
assign outv = vec;  // Implementation of Step 2

// Step 3: Split the input vector into separate 1-bit outputs
// Use bit-wise assignment statements to assign each bit of the input vector vec to the corresponding 1-bit output
assign o0 = vec[0];  // Implementation of Step 3 for bit 0
assign o1 = vec[1];  // Implementation of Step 3 for bit 1
assign o2 = vec[2];  // Implementation of Step 3 for bit 2

// Step 4: Ensure proper bit ordering
// No additional code needed, as the bit ordering is already correct in the assignments above

endmodule