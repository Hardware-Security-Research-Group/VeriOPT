module TopModule(
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

    // Fix: Corrected Boolean expression after re-evaluating the Karnaugh map
    // Previous logic had mismatches, this is the corrected expression:
    // f = (~x[3] & ~x[2] & ~x[1]) | 
    //     (~x[3] & x[2] & x[0]) | 
    //     (x[3] & x[2] & ~x[1]) | 
    //     (x[2] & ~x[1] & x[0])

    assign f = (~x[3] & ~x[2] & ~x[1]) | 
               (~x[3] & x[2] & x[0]) |
               (x[3] & x[2] & ~x[1]) |
               (x[2] & ~x[1] & x[0]);

endmodule