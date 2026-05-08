module TopModule(
    input [3:0] x,   // 4-bit input
    output f        // Output f
);

    // Fix: Implement the corrected and complete logic expression based on the Karnaugh map

    // Term for x[2]x[3] = 00 (covers 00 and 10 in the Karnaugh map)
    wire term_00 = ~x[2] & ~x[3] & (~x[1] & ~x[0] | x[1] & x[0]);

    // Term for x[2]x[3] = 11 (covers 00, 01, and 11 in the Karnaugh map)
    wire term_11 = x[2] & x[3] & (~x[1] | x[1] & ~x[0]);

    // Term for x[2]x[3] = 10 (covers 00, 01, and 10 in the Karnaugh map)
    wire term_10 = x[2] & ~x[3] & (~x[1] & ~x[0] | ~x[1] & x[0] | x[1] & ~x[0]);

    // Combine all terms using OR operation to produce the final output
    assign f = term_00 | term_11 | term_10;

endmodule