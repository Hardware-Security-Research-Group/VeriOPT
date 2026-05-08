module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // 1-bit output
);

// Fix: Correct the logic for f using the accurate Boolean expression
// The corrected expression for f is:
// f = (x[3] & x[2] & ~x[1]) | (x[3] & x[2] & x[1]) | (x[3] & ~x[1] & x[2]) | (~x[3] & x[2] & x[1])

assign f = (x[3] & x[2] & ~x[1]) | (x[3] & x[2] & x[1]) | (x[3] & ~x[1] & x[2]) | (~x[3] & x[2] & x[1]);

endmodule