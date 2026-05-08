module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Corrected Boolean expression based on re-evaluation of the Karnaugh map:
    // out = a'b'c'd' + a'b'cd' + a'b'cd + a'bc'd' + ab'c'd' + ab'cd' + abc'd + abcd

    wire na, nb, nc, nd;
    wire term1, term2, term3, term4, term5, term6, term7, term8;

    // Generate inverted signals for inputs
    assign na = ~a;
    assign nb = ~b;
    assign nc = ~c;
    assign nd = ~d;

    // Define terms based on the corrected Boolean expression
    assign term1 = na & nb & nc & nd;  // a'b'c'd'
    assign term2 = na & nb & c & nd;   // a'b'cd'
    assign term3 = na & nb & c & d;    // a'b'cd
    assign term4 = na & b & nc & nd;   // a'bc'd'
    assign term5 = a & nb & nc & nd;   // ab'c'd'
    assign term6 = a & nb & c & nd;    // ab'cd'
    assign term7 = a & b & nc & d;     // abc'd
    assign term8 = a & b & c & d;      // abcd

    // Combine terms to form the final output
    assign out = term1 | term2 | term3 | term4 | term5 | term6 | term7 | term8;

endmodule