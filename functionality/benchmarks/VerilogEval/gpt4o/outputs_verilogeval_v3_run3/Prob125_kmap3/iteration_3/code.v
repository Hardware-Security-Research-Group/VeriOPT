module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected expression based on a re-evaluation of the Karnaugh map
// Previous incorrect expression: out = (b & c) | (c & ~d) | (~a & b)
// Updated expression to correctly handle all conditions from the Karnaugh map
// New expression: out = (c & ~b) | (a & b) | (c & d)
assign out = (c & ~b) | (a & b) | (c & d);

endmodule