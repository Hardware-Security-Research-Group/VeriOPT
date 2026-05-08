module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Further corrected the simplified boolean expression based on the Karnaugh map analysis
// The previous expression did not fully cover all the conditions specified by the map
// New expression: (~a & ~b & c) | (a & b) | (a & ~b & ~d) | (b & c & ~d)

assign out = (~a & ~b & c) | (a & b) | (a & ~b & ~d) | (b & c & ~d);

endmodule