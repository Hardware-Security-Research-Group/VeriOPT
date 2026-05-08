module TopModule (
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

// Fix: Corrected logic expression based on the Karnaugh map analysis
// The logic now correctly covers all conditions where 'f' should be 1
assign f = (x[3] & ~x[4]) | // Covers 10xx
           (x[2] & x[1] & ~x[3]) | // Covers x11x with x[3] = 0
           (x[3] & x[2] & ~x[1]); // Covers 11x0

endmodule