module TopModule (
    input [3:0] x,  // 4-bit input vector
    output f        // 1-bit output
);

// Step 1: Analyze the Karnaugh map and derive logic expression
// f = (x[3] & x[4]) | (x[3] & ~x[2]) | (~x[3] & x[4] & x[1])

// Step 2: Implement the logic in Verilog
assign f = (x[3] & x[4]) | // Condition 1: x[3]x[4] = 11
           (x[3] & ~x[2]) | // Condition 2: x[3]x[4] = 10, x[1]x[2] = 00, 01
           (~x[3] & x[4] & x[1]); // Condition 3: x[3]x[4] = 01, x[1]x[2] = 11

endmodule