module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // 1-bit output
);

    // Step 1: Declare intermediate wires for the logic terms
    wire term1, term2, term3, term4, term5;

    // Step 2: Implement the logic for each term based on the simplified expression
    // term1: ~x3 & ~x2 & (~x1 & ~x0 or x1 & x0)
    assign term1 = ~x[3] & ~x[2] & ((~x[1] & ~x[0]) | (x[1] & x[0]));

    // term2: x3 & (x2 & ~x1)
    assign term2 = x[3] & (x[2] & ~x[1]);

    // term3: x3 & (~x2 & ~x0)
    assign term3 = x[3] & (~x[2] & ~x[0]);

    // term4: ~x3 & x2 & x1 & ~x0
    assign term4 = ~x[3] & x[2] & x[1] & ~x[0];

    // Step 3: Combine all terms to form the output f
    assign f = term1 | term2 | term3 | term4;

endmodule