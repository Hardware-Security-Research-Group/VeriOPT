// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input [2:0] vec,  // 3-bit input vector
    output [2:0] outv,  // 3-bit output vector
    output o2,  // 1-bit output
    output o1,  // 1-bit output
    output o0  // 1-bit output
);

// Step 2: Assign the input vector vec to the output outv
// outv should be equal to vec
assign outv = vec;  // Implementation of step 2

// Step 3: Split the input vector vec into three separate 1-bit outputs
// o0 should be connected to the least significant bit (LSB) of vec (position 0)
// o1 should be connected to the middle bit of vec (position 1)
// o2 should be connected to the most significant bit (MSB) of vec (position 2)
assign o0 = vec[0];  // Implementation of step 3 for o0
assign o1 = vec[1];  // Implementation of step 3 for o1
assign o2 = vec[2];  // Implementation of step 3 for o2

endmodule