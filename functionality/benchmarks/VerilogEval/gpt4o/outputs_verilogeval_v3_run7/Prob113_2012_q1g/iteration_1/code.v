module TopModule(
    input [3:0] x,   // 4-bit input
    output f        // Output f
);

    // Step 3: Implement the corrected logic expression using AND and OR operations
    // This logic is derived from the re-evaluated Karnaugh map

    // Fix: Implement the corrected logic expression based on the Karnaugh map analysis
    // Term for x[2]x[3] = 00 (00, 10)
    wire term_00_10 = ~x[3] & ~x[2] & (~x[1] | x[0]);

    // Term for x[2]x[3] = 11 (00, 01, 11)
    wire term_11 = x[3] & x[2] & (~x[0] | x[1]);

    // Term for x[2]x[3] = 10 (00, 01, 10)
    wire term_10 = x[2] & ~x[3] & (~x[0] | x[1]);

    // Fix: Combine the terms using OR operations to determine the final output
    assign f = term_00_10 | term_11 | term_10;

endmodule