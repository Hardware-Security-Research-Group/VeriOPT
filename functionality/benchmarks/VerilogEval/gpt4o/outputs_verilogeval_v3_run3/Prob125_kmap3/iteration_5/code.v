module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected expression based on a re-evaluation of the Karnaugh map
// Previous expression: out = (b & c) | (~a & d) | (a & ~b)
// Updated expression to correctly handle all conditions from the Karnaugh map
// New expression: out = (~a & c) | (a & b) | (b & ~d)
assign out = (~a & c) | (a & b) | (b & ~d);

endmodule