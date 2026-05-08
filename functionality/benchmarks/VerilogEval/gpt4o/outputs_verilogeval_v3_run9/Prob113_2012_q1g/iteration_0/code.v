module TopModule(
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

    // Step 2: Implementing the Boolean expression derived from the Karnaugh map

    // The Karnaugh map provided is:
    // x[0]x[1]
    // x[2]x[3]  00  01  11  10
    //   00     | 1 | 0 | 0 | 1 |
    //   01     | 0 | 0 | 0 | 0 |
    //   11     | 1 | 1 | 1 | 0 |
    //   10     | 1 | 1 | 0 | 1 |

    // The minterms where f is 1 are: m(0), m(3), m(8), m(9), m(10), m(11), m(12), m(13)

    // Expressed as a Boolean expression:
    // f = (~x[2] & ~x[3] & ~x[0]) | (~x[2] & x[3] & x[0]) |
    //     (x[2] & ~x[3] & ~x[1]) | (x[2] & x[3] & ~x[0])

    assign f = (~x[2] & ~x[3] & ~x[0]) | 
               (~x[2] & x[3] & x[0]) |
               (x[2] & ~x[3] & ~x[1]) |
               (x[2] & x[3] & ~x[0]);

endmodule