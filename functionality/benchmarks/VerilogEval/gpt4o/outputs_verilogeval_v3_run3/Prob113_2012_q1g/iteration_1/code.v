module TopModule (
    input [3:0] x,  // 4-bit input
    output f       // 1-bit output
);

    // Implement the corrected Boolean expression based on the re-evaluation of the Karnaugh map
    // Corrected expression: 
    // f = (~x[3] & ~x[1] & (~x[2] & ~x[0] | x[2] & x[0])) | (x[2] & x[3] & x[1]) | (x[2] & ~x[3] & x[1] & ~x[0])
    
    // Calculate each part of the expression
    wire part1 = ~x[3] & ~x[1] & (~x[2] & ~x[0] | x[2] & x[0]); // Covers conditions with x[3] = 0 and x[1] = 0
    wire part2 = x[2] & x[3] & x[1];                           // Covers condition with all x[2], x[3], and x[1] = 1
    wire part3 = x[2] & ~x[3] & x[1] & ~x[0];                  // Covers specific condition for x[2] = 1, x[3] = 0, x[1] = 1, x[0] = 0

    // Assign the final result to the output f
    assign f = part1 | part2 | part3;

endmodule