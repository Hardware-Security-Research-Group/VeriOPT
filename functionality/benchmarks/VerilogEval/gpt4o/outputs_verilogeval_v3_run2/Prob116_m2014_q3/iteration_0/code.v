module TopModule (
    input [3:0] x,   // 4-bit input
    output f        // 1-bit output
);

// Step 2: Derive the Boolean expression based on Karnaugh map analysis
// Simplified expression: 
// f = (x[3] & x[4]) | (x[3] & ~x[4] & ~x[1]) | (~x[3] & ~x[4] & x[1])

// Step 3: Implement the simplified Boolean expression using Verilog logic
assign f = (x[3] & x[4]) |             // x[3]x[4] = 11, x[1]x[2] = 00, 01
           (x[3] & ~x[4] & ~x[1]) |    // x[3]x[4] = 10, x[1]x[2] = 00
           (~x[3] & ~x[4] & x[1]);     // x[3]x[4] = 01, x[1]x[2] = 10

endmodule