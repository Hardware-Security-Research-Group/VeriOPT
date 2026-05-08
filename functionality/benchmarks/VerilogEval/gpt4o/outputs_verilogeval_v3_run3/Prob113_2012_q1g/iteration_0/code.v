module TopModule (
    input [3:0] x,  // 4-bit input
    output f       // 1-bit output
);

    // Step 2: Implement the derived Boolean expression using Verilog logic operators
    // Boolean expression derived: f = ~x[3] & ~x[1] | x[2] & x[3] | ~x[2] & ~x[3] & x[0]

    // Compute each term of the expression
    wire term1 = ~x[3] & ~x[1];          // ~x[3] & ~x[1]
    wire term2 = x[2] & x[3];            // x[2] & x[3]
    wire term3 = ~x[2] & ~x[3] & x[0];   // ~x[2] & ~x[3] & x[0]

    // Step 3: Assign the result to the output f
    assign f = term1 | term2 | term3;

endmodule