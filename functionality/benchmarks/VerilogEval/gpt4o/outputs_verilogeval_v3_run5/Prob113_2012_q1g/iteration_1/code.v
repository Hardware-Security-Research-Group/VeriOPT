module TopModule(
    input [3:0] x, // 4-bit input
    output f      // 1-bit output
);

    // Fix: Corrected Boolean expression based on re-evaluated Karnaugh map
    // Implementing the logic derived from the Karnaugh map analysis
    assign f = (~x[3] & ~x[2] & ~x[1] & ~x[0]) |  // Group for (00, 00)
               (x[3] & x[2] & ~x[1]) |           // Group for (11, 00), (11, 01), (11, 11)
               (x[3] & ~x[2]);                   // Group for (10, 00), (10, 01), (10, 10)

endmodule