module TopModule (
    input a,
    input b,
    input c,
    input d,
    input e,
    output [24:0] out
);

// Implementation Step 1: Declare the module with input and output ports

// Implementation Step 2: Implement pairwise comparisons
// Using XOR operation to determine equality: ~(x ^ y)

// Implementation Step 3: Assign comparisons to output vector
// Assign the results of each pairwise comparison to the respective bit positions

assign out[24] = ~(a ^ a); // Comparison: a with a
assign out[23] = ~(a ^ b); // Comparison: a with b
assign out[22] = ~(a ^ c); // Comparison: a with c
assign out[21] = ~(a ^ d); // Comparison: a with d
assign out[20] = ~(a ^ e); // Comparison: a with e

assign out[19] = ~(b ^ a); // Comparison: b with a
assign out[18] = ~(b ^ b); // Comparison: b with b
assign out[17] = ~(b ^ c); // Comparison: b with c
assign out[16] = ~(b ^ d); // Comparison: b with d
assign out[15] = ~(b ^ e); // Comparison: b with e

assign out[14] = ~(c ^ a); // Comparison: c with a
assign out[13] = ~(c ^ b); // Comparison: c with b
assign out[12] = ~(c ^ c); // Comparison: c with c
assign out[11] = ~(c ^ d); // Comparison: c with d
assign out[10] = ~(c ^ e); // Comparison: c with e

assign out[9]  = ~(d ^ a); // Comparison: d with a
assign out[8]  = ~(d ^ b); // Comparison: d with b
assign out[7]  = ~(d ^ c); // Comparison: d with c
assign out[6]  = ~(d ^ d); // Comparison: d with d
assign out[5]  = ~(d ^ e); // Comparison: d with e

assign out[4]  = ~(e ^ a); // Comparison: e with a
assign out[3]  = ~(e ^ b); // Comparison: e with b
assign out[2]  = ~(e ^ c); // Comparison: e with c
assign out[1]  = ~(e ^ d); // Comparison: e with d
assign out[0]  = ~(e ^ e); // Comparison: e with e

// Implementation Step 4: Ensure module correctness
// Implementation Step 5: Include comments to indicate comparisons

endmodule