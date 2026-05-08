module TopModule (
    input [3:0] in,
    output [3:0] out_both,
    output [3:0] out_any,
    output [3:0] out_different
);

// Step 2: Implement out_both
// Substep 2.1: Calculate each bit for out_both
assign out_both[0] = in[0] & in[1]; // Both in[0] and in[1] are '1'
assign out_both[1] = in[1] & in[2]; // Both in[1] and in[2] are '1'
assign out_both[2] = in[2] & in[3]; // Both in[2] and in[3] are '1'
assign out_both[3] = 1'b0;          // Not needed for in[3], initialize to '0'

// Step 3: Implement out_any
// Substep 3.1: Calculate each bit for out_any
assign out_any[0] = 1'b0;           // Not needed for in[0], initialize to '0'
assign out_any[1] = in[1] | in[0];  // Either in[1] or in[0] is '1'
assign out_any[2] = in[2] | in[1];  // Either in[2] or in[1] is '1'
assign out_any[3] = in[3] | in[2];  // Either in[3] or in[2] is '1'

// Step 4: Implement out_different
// Substep 4.1: Calculate each bit for out_different with confirmed wrapping logic
assign out_different[0] = in[0] ^ in[3]; // Fix: Correct wrap-around logic: in[0] is different from in[3]
assign out_different[1] = in[1] ^ in[0]; // in[1] is different from in[0]
assign out_different[2] = in[2] ^ in[1]; // in[2] is different from in[1]
assign out_different[3] = in[3] ^ in[2]; // in[3] is different from in[2]

endmodule