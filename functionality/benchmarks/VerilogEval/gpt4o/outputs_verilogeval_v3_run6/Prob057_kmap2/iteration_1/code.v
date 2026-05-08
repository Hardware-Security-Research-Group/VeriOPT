module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Re-derived simplified Boolean expression based on the Karnaugh map:
    // out = a'b' + a'd + b'c'd + bcd

    wire na, nb, nc, nd;
    wire term1, term2, term3, term4;

    // Generate inverted signals for inputs
    assign na = ~a;
    assign nb = ~b;
    assign nc = ~c;
    assign nd = ~d;

    // Define terms based on the corrected simplified expression
    assign term1 = na & nb;        // a'b'
    assign term2 = na & d;         // a'd
    assign term3 = nb & nc & d;    // b'c'd
    assign term4 = b & c & d;      // bcd

    // Combine terms to form the final output
    assign out = term1 | term2 | term3 | term4;

endmodule