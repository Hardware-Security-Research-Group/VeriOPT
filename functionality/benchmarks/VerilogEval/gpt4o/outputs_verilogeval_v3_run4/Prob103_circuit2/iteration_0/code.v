module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 2: Implement the logic derived from the truth table
// q = a'b'c'd + ab'cd' + a'bc'd' + abc'd' + a'b'cd + ab'c'd

assign q = (~a & ~b & ~c & ~d) |  // 0000 -> q = 1
           ( a & ~b &  c & ~d) |  // 1010 -> q = 1
           (~a &  b &  c & ~d) |  // 0110 -> q = 1
           ( a &  b & ~c & ~d) |  // 1100 -> q = 1
           (~a & ~b &  c &  d) |  // 0011 -> q = 1
           ( a & ~b & ~c &  d);   // 1001 -> q = 1

endmodule