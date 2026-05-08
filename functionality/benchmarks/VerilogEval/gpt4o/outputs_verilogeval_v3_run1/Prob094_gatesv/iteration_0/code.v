module TopModule (
    input [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 3: Implement Logic for `out_both`
// Calculate if both a bit and its left neighbor are '1'.
// out_both[3] is set to 0 since in[3] has no left neighbor.
assign out_both[3] = 1'b0; // No left neighbor for in[3]
assign out_both[2:0] = in[2:0] & in[3:1]; // Bitwise AND with left neighbor

// Step 4: Implement Logic for `out_any`
// Calculate if any of a bit and its right neighbor are '1'.
// out_any[0] is set to 0 since in[0] has no right neighbor.
assign out_any[0] = 1'b0; // No right neighbor for in[0]
assign out_any[3:1] = in[3:1] | in[2:0]; // Bitwise OR with right neighbor

// Step 5: Implement Logic for `out_different`
// Calculate if a bit is different from its left neighbor, with wrapping considered.
assign out_different[3:0] = in[3:0] ^ {in[0], in[3:1]}; // Bitwise XOR with left neighbor, wrapping for in[3]

endmodule