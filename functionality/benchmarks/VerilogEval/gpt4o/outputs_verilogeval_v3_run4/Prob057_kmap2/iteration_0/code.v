// Step 1: Declare the module with specified input and output ports
module TopModule (
    input a,   // Input a
    input b,   // Input b
    input c,   // Input c
    input d,   // Input d
    output out // Output out
);

// Step 2: Derive the logic expression from the Karnaugh map
// The minterms for which the output is '1': m0, m1, m3, m4, m7, m8, m9, m11, m12, m13, m14
// Simplified logic expression (using Karnaugh map minimization):
// out = (!c && !d) || (!a && !b && c) || (b && d) || (!a && b && !c)

assign out = (~c & ~d) | (~a & ~b & c) | (b & d) | (~a & b & ~c);

endmodule