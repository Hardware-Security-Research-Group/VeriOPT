module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

// Step 1: Implement the logic for the derived Boolean expression for q
// The expression is:
// q = (~a & ~b & ~c & ~d) | (~a & ~b & c & d) | (~a & b & ~c & d) | (~a & b & c & ~d) |
//     (a & ~b & ~c & d) | (a & ~b & c & ~d) | (a & b & ~c & ~d) | (a & b & c & d)

// Intermediate wires for negated inputs
wire na, nb, nc, nd;

// Step 2: Invert the inputs
assign na = ~a;
assign nb = ~b;
assign nc = ~c;
assign nd = ~d;

// Step 3: Create wires for each product term in the expression
wire term1, term2, term3, term4, term5, term6, term7, term8;

// Step 4: Implement each product term using AND gates
assign term1 = na & nb & nc & nd;
assign term2 = na & nb & c & d;
assign term3 = na & b & nc & d;
assign term4 = na & b & c & nd;
assign term5 = a & nb & nc & d;
assign term6 = a & nb & c & nd;
assign term7 = a & b & nc & nd;
assign term8 = a & b & c & d;

// Step 5: Implement the OR gate to combine all product terms
assign q = term1 | term2 | term3 | term4 | term5 | term6 | term7 | term8;

endmodule