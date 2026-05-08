module TopModule(
    input [2:0] vec,    // 3-bit input vector
    output [2:0] outv,  // 3-bit output vector
    output o2,          // 1-bit output for vec[2]
    output o1,          // 1-bit output for vec[1]
    output o0           // 1-bit output for vec[0]
);

// Step 3: Output Assignments
// Assign the input vector to the output vector directly
assign outv = vec; 

// Assign each bit of the input vector to the respective 1-bit outputs
assign o0 = vec[0]; // Connect o0 to vec[0]
assign o1 = vec[1]; // Connect o1 to vec[1]
assign o2 = vec[2]; // Connect o2 to vec[2]

endmodule