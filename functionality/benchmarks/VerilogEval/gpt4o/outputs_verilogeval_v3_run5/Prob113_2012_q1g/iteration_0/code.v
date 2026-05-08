module TopModule(
    input [3:0] x, // 4-bit input
    output f      // 1-bit output
);

    // Step 1 & 2: Analyze the Karnaugh map and derive the Boolean expression
    // Based on the Karnaugh map, the expression for `f` is derived as follows:
    // f = (x[2] & ~x[3] & x[0]) | (x[2] & x[3] & ~x[1]) | (~x[2] & x[3] & ~x[0]) | (~x[2] & ~x[3] & ~x[1])

    // Step 3: Implement the Boolean expression using logical operators
    assign f = (x[2] & ~x[3] & x[0]) |  // Group 1
               (x[2] & x[3] & ~x[1]) | // Group 2
               (~x[2] & x[3] & ~x[0]) | // Group 3
               (~x[2] & ~x[3] & ~x[1]); // Group 4

endmodule