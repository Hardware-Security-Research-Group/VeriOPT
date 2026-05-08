module TopModule (
    input [3:0] x, // 4-bit input vector
    output f      // 1-bit output
);

    // Step 2: Analyze the Karnaugh Map
    // Step 3: Develop the Boolean Expression
    // f = (x[3] & ~x[4]) | (x[3] & x[2]) | (~x[1] & x[2] & x[4])

    // Step 5: Implement the Logic Function
    assign f = (x[3] & ~x[4]) | (x[3] & x[2]) | (~x[1] & x[2] & x[4]);

    // End of TopModule implementation

endmodule