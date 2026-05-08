module TopModule (
    input [3:0] x,  // 4-bit input
    output f        // 1-bit output
);

// Step 1: Implement the logic for f using the simplified Boolean expression
// f = (x[3] & x[4]) | (x[3] & !x[4] & x[2])

assign f = (x[3] & x[4]) | (x[3] & ~x[2] & x[1]);

endmodule