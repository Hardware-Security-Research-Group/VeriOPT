module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected Boolean expression based on re-evaluation of the Karnaugh map:
    // out = a'c'd' + a'cd' + a'd + ab'd + acd + bcd

    wire na, nb, nc, nd;
    wire term1, term2, term3, term4, term5, term6;

    // Generate inverted signals for inputs
    assign na = ~a;
    assign nb = ~b;
    assign nc = ~c;
    assign nd = ~d;

    // Define terms based on the corrected Boolean expression
    assign term1 = na & nc & nd;   // a'c'd'
    assign term2 = na & c & nd;    // a'cd'
    assign term3 = na & d;         // a'd
    assign term4 = a & nb & d;     // ab'd
    assign term5 = a & c & d;      // acd
    assign term6 = b & c & d;      // bcd

    // Combine terms to form the final output
    assign out = term1 | term2 | term3 | term4 | term5 | term6;

endmodule