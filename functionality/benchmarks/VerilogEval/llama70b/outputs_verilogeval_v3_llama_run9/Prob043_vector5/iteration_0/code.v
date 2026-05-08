// Step 1: Module Declaration
module TopModule(
    input a,
    input b,
    input c,
    input d,
    input e,
    output [24:0] out
);

// Step 2: Internal Signal Declaration
wire [24:0] comparisons;

// Step 3: Pairwise Comparison Logic
// out[24] = ~(a ^ a)
// out[23] = ~(a ^ b)
// out[22] = ~(a ^ c)
// out[21] = ~(a ^ d)
// out[20] = ~(a ^ e)
// out[19] = ~(b ^ a)
// out[18] = ~(b ^ b)
// out[17] = ~(b ^ c)
// out[16] = ~(b ^ d)
// out[15] = ~(b ^ e)
// out[14] = ~(c ^ a)
// out[13] = ~(c ^ b)
// out[12] = ~(c ^ c)
// out[11] = ~(c ^ d)
// out[10] = ~(c ^ e)
// out[9] = ~(d ^ a)
// out[8] = ~(d ^ b)
// out[7] = ~(d ^ c)
// out[6] = ~(d ^ d)
// out[5] = ~(d ^ e)
// out[4] = ~(e ^ a)
// out[3] = ~(e ^ b)
// out[2] = ~(e ^ c)
// out[1] = ~(e ^ d)
// out[0] = ~(e ^ e)
assign comparisons[24] = ~(a ^ a);
assign comparisons[23] = ~(a ^ b);
assign comparisons[22] = ~(a ^ c);
assign comparisons[21] = ~(a ^ d);
assign comparisons[20] = ~(a ^ e);
assign comparisons[19] = ~(b ^ a);
assign comparisons[18] = ~(b ^ b);
assign comparisons[17] = ~(b ^ c);
assign comparisons[16] = ~(b ^ d);
assign comparisons[15] = ~(b ^ e);
assign comparisons[14] = ~(c ^ a);
assign comparisons[13] = ~(c ^ b);
assign comparisons[12] = ~(c ^ c);
assign comparisons[11] = ~(c ^ d);
assign comparisons[10] = ~(c ^ e);
assign comparisons[9] = ~(d ^ a);
assign comparisons[8] = ~(d ^ b);
assign comparisons[7] = ~(d ^ c);
assign comparisons[6] = ~(d ^ d);
assign comparisons[5] = ~(d ^ e);
assign comparisons[4] = ~(e ^ a);
assign comparisons[3] = ~(e ^ b);
assign comparisons[2] = ~(e ^ c);
assign comparisons[1] = ~(e ^ d);
assign comparisons[0] = ~(e ^ e);

// Step 4: Assignment of Comparison Results
assign out = comparisons;

endmodule