module TopModule(
    input [3:0] in,           // 4-bit input vector
    output [3:0] out_both,    // 4-bit output for both condition
    output [3:0] out_any,     // 4-bit output for any condition
    output [3:0] out_different // 4-bit output for different condition
);

// Step 2: Calculate out_both
// - out_both[i] is 1 if both in[i] and in[i+1] are 1
// - out_both[3] is not used, so assign 0
assign out_both[3] = 0; // Unused
assign out_both[2] = in[2] & in[3];
assign out_both[1] = in[1] & in[2];
assign out_both[0] = in[0] & in[1];

// Step 3: Calculate out_any
// - out_any[i] is 1 if either in[i] or in[i-1] is 1
// - out_any[0] is not used, so assign 0
assign out_any[3] = in[3] | in[2];
assign out_any[2] = in[2] | in[1];
assign out_any[1] = in[1] | in[0];
assign out_any[0] = 0; // Unused

// Step 4: Calculate out_different
// - out_different[i] is 1 if in[i] is different from in[i+1]
// - For wrap around, out_different[3] compares in[3] with in[0]
assign out_different[3] = in[3] ^ in[0]; // Wrap-around comparison
assign out_different[2] = in[2] ^ in[3];
assign out_different[1] = in[1] ^ in[2];
assign out_different[0] = in[0] ^ in[1];

endmodule