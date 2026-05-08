module TopModule(
    input [3:0] x,   // 4-bit input
    output f        // Output f
);

    // Intermediate wires for product terms from Karnaugh map
    wire term1, term2, term3, term4, term5, term6, term7, term8;

    // Step 3: Implement the logic expression using AND operations for each product term
    assign term1 = ~x[3] & ~x[2] & ~x[1] & ~x[0];  // For 00,00
    assign term2 = ~x[3] & ~x[2] &  x[1] & ~x[0];  // For 00,10
    assign term3 =  x[3] &  x[2] & ~x[1] & ~x[0];  // For 11,00
    assign term4 =  x[3] &  x[2] & ~x[1] &  x[0];  // For 11,01
    assign term5 =  x[3] &  x[2] &  x[1] &  x[0];  // For 11,11
    assign term6 =  x[3] & ~x[2] & ~x[1] & ~x[0];  // For 10,00
    assign term7 =  x[3] & ~x[2] & ~x[1] &  x[0];  // For 10,01
    assign term8 =  x[3] & ~x[2] &  x[1] & ~x[0];  // For 10,10

    // Step 4: Combine the product terms using OR operations to calculate f
    assign f = term1 | term2 | term3 | term4 | term5 | term6 | term7 | term8;

endmodule