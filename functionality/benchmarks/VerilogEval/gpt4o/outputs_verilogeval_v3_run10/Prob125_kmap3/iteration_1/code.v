module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected the simplified boolean expression based on the Karnaugh map analysis
// The previous expression did not fully cover the conditions specified by the map
// New expression: (~a & ~b & c) | (a & b) | (a & ~b & ~d)

assign out = (~a & ~b & c) | (a & b) | (a & ~b & ~d);

endmodule