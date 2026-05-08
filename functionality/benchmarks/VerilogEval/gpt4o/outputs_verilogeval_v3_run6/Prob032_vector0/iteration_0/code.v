module TopModule (
    input [2:0] vec,   // 3-bit input vector
    output [2:0] outv, // 3-bit output vector
    output o2,         // 1-bit output connected to vec[2]
    output o1,         // 1-bit output connected to vec[1]
    output o0          // 1-bit output connected to vec[0]
);

// Step 3a: Assign the input vector 'vec' to the output vector 'outv'
assign outv = vec;

// Step 3b: Assign each bit of 'vec' to the corresponding 1-bit outputs
assign o2 = vec[2]; // Connect the most significant bit of 'vec' to 'o2'
assign o1 = vec[1]; // Connect the middle bit of 'vec' to 'o1'
assign o0 = vec[0]; // Connect the least significant bit of 'vec' to 'o0'

endmodule