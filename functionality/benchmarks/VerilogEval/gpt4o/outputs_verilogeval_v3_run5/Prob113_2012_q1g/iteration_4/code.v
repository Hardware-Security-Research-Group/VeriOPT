module TopModule(
    input [3:0] x, // 4-bit input
    output f      // 1-bit output
);

    // Fix: Corrected Boolean expression based on re-evaluated Karnaugh map
    // Implementing the logic derived from the Karnaugh map analysis
    assign f = (~x[2] & ~x[3] & ~x[1]) |  // Group for x[2]x[3] = 00, x[0]x[1] = 00
               (~x[2] & ~x[3] & x[0])  |  // Group for x[2]x[3] = 00, x[0]x[1] = 10
               (x[2] & x[3] & ~x[0])   |  // Group for x[2]x[3] = 11, x[0]x[1] = 00
               (x[2] & x[3] & x[1])    |  // Group for x[2]x[3] = 11, x[0]x[1] = 01
               (x[2] & ~x[3] & ~x[1])  |  // Group for x[2]x[3] = 10, x[0]x[1] = 00
               (x[2] & ~x[3] & x[0]);     // Group for x[2]x[3] = 10, x[0]x[1] = 10

endmodule