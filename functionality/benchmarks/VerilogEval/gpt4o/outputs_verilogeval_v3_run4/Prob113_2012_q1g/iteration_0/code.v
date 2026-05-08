module TopModule (
    input [3:0] x,   // Step 4: Declare the module with input x (4 bits)
    output f        // Step 4: Declare the output f
);

    // Step 5: Implement the logic function derived from the Karnaugh map
    // From the Karnaugh map:
    // x[2]x[3]  00  01  11  10
    //   00     | 1 | 0 | 0 | 1 |
    //   01     | 0 | 0 | 0 | 0 |
    //   11     | 1 | 1 | 1 | 0 |
    //   10     | 1 | 1 | 0 | 1 |

    // The simplified Boolean expression for f is:
    // f = (~x[3] & ~x[2] & ~x[1] & x[0]) | 
    //     (~x[3] & x[2] & ~x[1] & x[0]) |
    //     (x[3] & ~x[2] & ~x[1] & ~x[0]) |
    //     (x[3] & ~x[2] & x[1] & ~x[0]) |
    //     (x[3] & x[2] & ~x[1] & ~x[0])

    // Step 5: Implement the logic for f using assign statement
    assign f = (~x[3] & ~x[2] & ~x[1] & x[0]) | 
               (~x[3] &  x[2] & ~x[1] & x[0]) |
               ( x[3] & ~x[2] & ~x[1] & ~x[0]) |
               ( x[3] & ~x[2] & x[1] & ~x[0]) |
               ( x[3] &  x[2] & ~x[1] & ~x[0]);

endmodule