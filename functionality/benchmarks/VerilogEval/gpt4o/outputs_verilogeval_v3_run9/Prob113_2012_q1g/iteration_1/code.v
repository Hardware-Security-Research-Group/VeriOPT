module TopModule(
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

    // Fix: Corrected Boolean expression based on Karnaugh map analysis
    // Original logic was incorrect, leading to mismatches in the simulation.
    // Correct expression derived from revisiting the Karnaugh map:
    // f = (~x[3] & ~x[1] & ~x[0]) | 
    //     (~x[3] & x[2] & x[1]) |
    //     (x[3] & x[2] & ~x[0]) |
    //     (x[2] & x[1] & x[0])

    assign f = (~x[3] & ~x[1] & ~x[0]) | 
               (~x[3] & x[2] & x[1]) |
               (x[3] & x[2] & ~x[0]) |
               (x[2] & x[1] & x[0]);

endmodule