module TopModule(
    // Step 1: Declare the input port vec as a 3-bit vector
    input [2:0] vec,
    // Step 1: Declare the output ports outv as a 3-bit vector, and o2, o1, o0 as 1-bit signals
    output [2:0] outv,
    output o2,
    output o1,
    output o0
);

// Step 2: Assign the input vector to the output vector outv
// Assign the input vec to the output outv
assign outv = vec;

// Step 3: Split the input vector into separate 1-bit outputs
// o0 should be connected to the least significant bit (bit 0) of the input vec
assign o0 = vec[0]; // Assign bit 0 of vec to o0
// o1 should be connected to the middle bit (bit 1) of the input vec
assign o1 = vec[1]; // Assign bit 1 of vec to o1
// o2 should be connected to the most significant bit (bit 2) of the input vec
assign o2 = vec[2]; // Assign bit 2 of vec to o2

endmodule