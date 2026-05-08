module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // 1-bit output
);

    // Fix: Implement the logic for each specific minterm based on the correct analysis of the Karnaugh map
    // Minterm m0: x[3:0] = 0000
    // Minterm m2: x[3:0] = 0010
    // Minterm m8: x[3:0] = 1000
    // Minterm m9: x[3:0] = 1001
    // Minterm m12: x[3:0] = 1100
    // Minterm m13: x[3:0] = 1101
    // Minterm m14: x[3:0] = 1110
    // Minterm m10: x[3:0] = 1010
    assign f = (~x[3] & ~x[2] & ~x[1] & ~x[0]) |  // m0
               (~x[3] & ~x[2] & x[1] & ~x[0]) |  // m2
               (x[3] & ~x[2] & ~x[1] & ~x[0]) |  // m8
               (x[3] & ~x[2] & ~x[1] & x[0]) |   // m9
               (x[3] & x[2] & ~x[1] & ~x[0]) |   // m12
               (x[3] & x[2] & ~x[1] & x[0]) |    // m13
               (x[3] & x[2] & x[1] & ~x[0]) |    // m14
               (x[3] & ~x[2] & x[1] & ~x[0]);    // m10

endmodule