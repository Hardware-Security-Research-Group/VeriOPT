module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

// Fix: Corrected expression based on a re-evaluation of the Karnaugh map
// Original incorrect expression: out = (a & b) | (~a & c)
// Updated expression to correctly handle all conditions from the Karnaugh map
// out = (~a & c) | (b & d) | (a & b)
assign out = (~a & c) | (b & d) | (a & b);

endmodule