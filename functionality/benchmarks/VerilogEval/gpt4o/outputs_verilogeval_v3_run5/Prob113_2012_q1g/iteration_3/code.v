module TopModule(
    input [3:0] x, // 4-bit input
    output f      // 1-bit output
);

    // Fix: Corrected Boolean expression based on re-evaluated Karnaugh map
    // Implementing the logic derived from the Karnaugh map analysis
    assign f = (~x[2] & ~x[3] & ~x[1]) |  // Part of Group 1
               (~x[2] & ~x[3] & x[0])  |  // Part of Group 1
               (x[2] & x[3] & x[0])    |  // Part of Group 2
               (x[2] & x[3] & x[1])    |  // Part of Group 2
               (x[2] & ~x[3] & ~x[1])  |  // Part of Group 3
               (x[2] & ~x[3] & x[0]);     // Part of Group 3

endmodule