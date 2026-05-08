module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected expression based on a re-evaluation of the Karnaugh map
// Previous expression: out = (c & ~b) | (a & b) | (c & d)
// Updated expression to correctly handle all conditions from the Karnaugh map
// New expression: out = (b & c) | (~a & d) | (a & ~b)
assign out = (b & c) | (~a & d) | (a & ~b);

endmodule