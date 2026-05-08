module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 2: Implement the derived Boolean expression
    // f = (~x3 & x2 & ~x1) | (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (x3 & x2 & x1)
    assign f = (~x3 & x2 & ~x1) |  // Corresponds to (0, 1, 0)
               (~x3 & x2 & x1)  |  // Corresponds to (0, 1, 1)
               (x3 & ~x2 & x1)  |  // Corresponds to (1, 0, 1)
               (x3 & x2 & x1);     // Corresponds to (1, 1, 1)

endmodule