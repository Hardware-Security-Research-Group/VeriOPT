module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Implementing the combinational logic for output q
    // Derived from the truth table and logic minterms

    // Minterm expressions
    wire m0 = ~a & ~b & ~c & ~d;  // For input 0000
    wire m1 = ~a & ~b & c & d;    // For input 0011
    wire m2 = ~a & b & ~c & d;    // For input 0101
    wire m3 = ~a & b & c & ~d;    // For input 0110
    wire m4 = a & ~b & ~c & d;    // For input 1001
    wire m5 = a & ~b & c & ~d;    // For input 1010
    wire m6 = a & b & ~c & ~d;    // For input 1100
    wire m7 = a & b & c & d;      // For input 1111

    // OR the minterms to produce the final output q
    assign q = m0 | m1 | m2 | m3 | m4 | m5 | m6 | m7;

endmodule