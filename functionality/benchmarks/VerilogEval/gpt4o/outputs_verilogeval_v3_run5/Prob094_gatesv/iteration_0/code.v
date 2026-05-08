module TopModule(
    input [3:0] in,        // 4-bit input vector
    output [3:0] out_both, // 4-bit output vector for both condition
    output [3:0] out_any,  // 4-bit output vector for any condition
    output [3:0] out_different // 4-bit output vector for different condition
);

// Step 3: Logic for out_both
// out_both[i] indicates if both in[i] and its left neighbor are '1'
assign out_both[2] = in[2] & in[3];
assign out_both[1] = in[1] & in[2];
assign out_both[0] = in[0] & in[1];
// out_both[3] is not assigned because in[3] has no left neighbor
assign out_both[3] = 1'b0; // Set the unused bit to 0

// Step 4: Logic for out_any
// out_any[i] indicates if either in[i] or its right neighbor is '1'
assign out_any[3] = in[3] | in[2];
assign out_any[2] = in[2] | in[1];
assign out_any[1] = in[1] | in[0];
// out_any[0] is not assigned because in[0] has no right neighbor
assign out_any[0] = 1'b0; // Set the unused bit to 0

// Step 5: Logic for out_different
// out_different[i] indicates if in[i] is different from its left neighbor
// Wrap-around for in[3] with in[0]
assign out_different[3] = in[3] ^ in[0];
assign out_different[2] = in[2] ^ in[3];
assign out_different[1] = in[1] ^ in[2];
assign out_different[0] = in[0] ^ in[1];

endmodule