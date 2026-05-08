module TopModule(
    input  [2:0] vec,
    output [2:0] outv,
    output o2,
    output o1,
    output o0
);

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration)

// Step 2: Assign the input vector to the output vector outv
assign outv = vec; // Assign the 3-bit input vector vec to the output vector outv

// Step 3: Split the input vector into separate 1-bit outputs
assign o0 = vec[0]; // Assign the least significant bit (LSB) of the input vector vec to output o0
assign o1 = vec[1]; // Assign the middle bit of the input vector vec to output o1
assign o2 = vec[2]; // Assign the most significant bit (MSB) of the input vector vec to output o2

endmodule