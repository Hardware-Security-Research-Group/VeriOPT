module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Re-evaluated and corrected Boolean expression based on the Karnaugh map:
    // out = a'd' + b'd + ac + bc

    wire na, nb, nc, nd;
    wire term1, term2, term3, term4;

    // Generate inverted signals for inputs
    assign na = ~a;
    assign nb = ~b;
    assign nc = ~c;
    assign nd = ~d;

    // Define terms based on the corrected Boolean expression
    assign term1 = na & nd;       // a'd'
    assign term2 = nb & nd;       // b'd
    assign term3 = a & c;         // ac
    assign term4 = b & c;         // bc

    // Combine terms to form the final output
    assign out = term1 | term2 | term3 | term4;

endmodule