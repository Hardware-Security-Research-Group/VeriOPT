module TopModule (
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

// Fix: Corrected logic expression based on the Karnaugh map analysis
// The logic now correctly covers all conditions where 'f' should be 1
assign f = (x[3] & x[4]) | // Condition for 11xx
           (~x[3] & x[2] & x[1]) | // Condition for 01x1
           (x[3] & ~x[4] & ~x[2]); // Condition for 10x0

endmodule