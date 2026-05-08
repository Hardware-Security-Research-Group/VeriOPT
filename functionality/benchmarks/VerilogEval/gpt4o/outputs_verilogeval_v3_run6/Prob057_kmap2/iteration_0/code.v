module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out
);

    // Step 1: Implement the derived Boolean expression
    // out = (a'bcd') + (a'bc'd') + (ab'cd) + (abc'd) + (abcd) + (ab'c'd) + (abc'd') + (abc'd) + (a'bcd)
    
    wire na, nb, nc, nd;
    wire term1, term2, term3, term4, term5, term6, term7, term8, term9;

    // Step 2: Generate inverted signals for inputs
    assign na = ~a;
    assign nb = ~b;
    assign nc = ~c;
    assign nd = ~d;

    // Step 3: Define terms based on the simplified expression
    assign term1 = na & b & c & nd;   // a'bcd'
    assign term2 = na & b & nc & nd;  // a'bc'd'
    assign term3 = a & nb & c & d;    // ab'cd
    assign term4 = a & b & nc & d;    // abc'd
    assign term5 = a & b & c & d;     // abcd
    assign term6 = a & nb & nc & d;   // ab'c'd
    assign term7 = a & b & nc & nd;   // abc'd'
    assign term8 = a & b & nc & d;    // abc'd
    assign term9 = na & b & c & d;    // a'bcd

    // Step 4: Combine terms to form the final output
    assign out = term1 | term2 | term3 | term4 | term5 | term6 | term7 | term8 | term9;

endmodule