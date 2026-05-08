module TopModule (
    input [3:0] x,  // 4-bit input
    output f       // 1-bit output
);

    // Implementing the corrected Boolean expression based on the re-evaluation of the Karnaugh map
    // Corrected expression:
    // f = (~x[3] & ~x[1] & ~x[2]) | (x[2] & x[3] & ~x[0]) | (x[2] & ~x[3] & x[0])

    // Calculate each part of the expression
    wire part1 = ~x[3] & ~x[1] & ~x[2]; // Covers 0000 and 0010
    wire part2 = x[2] & x[3] & ~x[0];   // Covers 1100, 1110, 1111
    wire part3 = x[2] & ~x[3] & x[0];   // Covers 1000, 1010, 1011

    // Assign the final result to the output f
    assign f = part1 | part2 | part3;

endmodule