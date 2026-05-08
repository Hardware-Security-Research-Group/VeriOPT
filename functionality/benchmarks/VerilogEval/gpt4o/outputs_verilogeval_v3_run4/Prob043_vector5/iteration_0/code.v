module TopModule (
    input a,
    input b,
    input c,
    input d,
    input e,
    output [24:0] out  // 25-bit output vector
);

// Step 3: Perform Pairwise Comparisons
// Each comparison checks if two bits are equal, using the XOR operation.
// If two bits are equal, the result will be 0; we use ~ to get 1 for equality.

assign out[24] = ~(a ^ a);  // Comparison of a with a
assign out[23] = ~(a ^ b);  // Comparison of a with b
assign out[22] = ~(a ^ c);  // Comparison of a with c
assign out[21] = ~(a ^ d);  // Comparison of a with d
assign out[20] = ~(a ^ e);  // Comparison of a with e

assign out[19] = ~(b ^ a);  // Comparison of b with a
assign out[18] = ~(b ^ b);  // Comparison of b with b
assign out[17] = ~(b ^ c);  // Comparison of b with c
assign out[16] = ~(b ^ d);  // Comparison of b with d
assign out[15] = ~(b ^ e);  // Comparison of b with e

assign out[14] = ~(c ^ a);  // Comparison of c with a
assign out[13] = ~(c ^ b);  // Comparison of c with b
assign out[12] = ~(c ^ c);  // Comparison of c with c
assign out[11] = ~(c ^ d);  // Comparison of c with d
assign out[10] = ~(c ^ e);  // Comparison of c with e

assign out[9]  = ~(d ^ a);  // Comparison of d with a
assign out[8]  = ~(d ^ b);  // Comparison of d with b
assign out[7]  = ~(d ^ c);  // Comparison of d with c
assign out[6]  = ~(d ^ d);  // Comparison of d with d
assign out[5]  = ~(d ^ e);  // Comparison of d with e

assign out[4]  = ~(e ^ a);  // Comparison of e with a
assign out[3]  = ~(e ^ b);  // Comparison of e with b
assign out[2]  = ~(e ^ c);  // Comparison of e with c
assign out[1]  = ~(e ^ d);  // Comparison of e with d
assign out[0]  = ~(e ^ e);  // Comparison of e with e

endmodule