module TopModule (
    input [3:0] x,  // 4-bit input x
    output f        // 1-bit output f
);

// Implementation of the function f based on the derived Boolean expression

// Step 1: Implement the logic for f using the simplified Boolean expression derived from the K-map
assign f = (x[3] & ~x[2] & ~x[1]) |  // Part of the expression: x[3] & ~x[2] & ~x[1]
           (~x[3] & ~x[2] & x[0]) | // Part of the expression: ~x[3] & ~x[2] & x[0]
           (x[3] & x[2] & ~x[1]);   // Part of the expression: x[3] & x[2] & ~x[1]

endmodule