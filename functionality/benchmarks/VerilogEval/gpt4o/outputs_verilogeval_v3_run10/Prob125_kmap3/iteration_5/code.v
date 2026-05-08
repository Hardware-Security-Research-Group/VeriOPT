module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected the simplified boolean expression derived from the Karnaugh map
// The previous expression did not fully cover all the conditions specified by the map
// New expression: (~a & c) | (b & c) | (a & ~b & d)

assign out = (~a & c) | (b & c) | (a & ~b & d);

endmodule