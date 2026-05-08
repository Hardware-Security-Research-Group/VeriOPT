module TopModule (
    input [3:0] x, // 4-bit input vector
    output f      // 1-bit output
);

    // Corrected Boolean Expression based on detailed Karnaugh Map analysis
    // Fix: Updated logic to reflect correct Karnaugh map interpretation
    // f = (~x[3] & x[4] & x[2]) | (x[3] & x[4]) | (x[3] & ~x[4] & ~x[1])

    assign f = (~x[3] & x[4] & x[2]) | (x[3] & x[4]) | (x[3] & ~x[4] & ~x[1]);

    // End of TopModule implementation with corrected logic

endmodule