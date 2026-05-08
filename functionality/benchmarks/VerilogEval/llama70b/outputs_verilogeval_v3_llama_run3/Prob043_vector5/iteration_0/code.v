// Step 1: Declare the module and ports
module TopModule(
    input  a,
    input  b,
    input  c,
    input  d,
    input  e,
    output [24:0] out
);

// Step 2-4: Generate all possible pairs of input signals, 
// compute the bitwise equality for each pair, and assign the computed values to the output vector
// Step 2: List all pairs of inputs
// (a, a), (a, b), (a, c), (a, d), (a, e), 
// (b, a), (b, b), (b, c), (b, d), (b, e), 
// (c, a), (c, b), (c, c), (c, d), (c, e), 
// (d, a), (d, b), (d, c), (d, d), (d, e), 
// (e, a), (e, b), (e, c), (e, d), (e, e)

// Step 3: Compute the bitwise equality for each pair
// Step 4: Assign the computed values to the output vector
assign out[24] = ~(a ^ a); // (a, a)
assign out[23] = ~(a ^ b); // (a, b)
assign out[22] = ~(a ^ c); // (a, c)
assign out[21] = ~(a ^ d); // (a, d)
assign out[20] = ~(a ^ e); // (a, e)
assign out[19] = ~(b ^ a); // (b, a)
assign out[18] = ~(b ^ b); // (b, b)
assign out[17] = ~(b ^ c); // (b, c)
assign out[16] = ~(b ^ d); // (b, d)
assign out[15] = ~(b ^ e); // (b, e)
assign out[14] = ~(c ^ a); // (c, a)
assign out[13] = ~(c ^ b); // (c, b)
assign out[12] = ~(c ^ c); // (c, c)
assign out[11] = ~(c ^ d); // (c, d)
assign out[10] = ~(c ^ e); // (c, e)
assign out[9] = ~(d ^ a); // (d, a)
assign out[8] = ~(d ^ b); // (d, b)
assign out[7] = ~(d ^ c); // (d, c)
assign out[6] = ~(d ^ d); // (d, d)
assign out[5] = ~(d ^ e); // (d, e)
assign out[4] = ~(e ^ a); // (e, a)
assign out[3] = ~(e ^ b); // (e, b)
assign out[2] = ~(e ^ c); // (e, c)
assign out[1] = ~(e ^ d); // (e, d)
assign out[0] = ~(e ^ e); // (e, e)

endmodule