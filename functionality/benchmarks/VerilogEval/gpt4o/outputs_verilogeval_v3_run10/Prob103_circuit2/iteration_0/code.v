module TopModule(
    input a,
    input b,
    input c,
    input d,
    output q
);

// Implementation of combinational logic for output q based on the truth table

// Step 1: Declare intermediate wires for each minterm
wire term1, term2, term3, term4, term5, term6, term7, term8;

// Step 2: Implement each minterm using AND gates
assign term1 = ~a & ~b & ~c & ~d; // Minterm for (a=0, b=0, c=0, d=0)
assign term2 = ~a & ~b & c & d;   // Minterm for (a=0, b=0, c=1, d=1)
assign term3 = ~a & b & ~c & d;   // Minterm for (a=0, b=1, c=0, d=1)
assign term4 = ~a & b & c & ~d;   // Minterm for (a=0, b=1, c=1, d=0)
assign term5 = a & ~b & ~c & d;   // Minterm for (a=1, b=0, c=0, d=1)
assign term6 = a & ~b & c & ~d;   // Minterm for (a=1, b=0, c=1, d=0)
assign term7 = a & b & ~c & ~d;   // Minterm for (a=1, b=1, c=0, d=0)
assign term8 = a & b & c & d;     // Minterm for (a=1, b=1, c=1, d=1)

// Step 3: Combine all minterms using OR gate to form the output q
assign q = term1 | term2 | term3 | term4 | term5 | term6 | term7 | term8;

endmodule