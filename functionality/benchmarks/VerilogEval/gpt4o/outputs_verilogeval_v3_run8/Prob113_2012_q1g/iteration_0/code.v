module TopModule (
    input [3:0] x, // 4-bit input
    output f      // 1-bit output
);

// Step 2: Derive and simplify the Boolean expression for `f`
// f = (x[2] & ~x[3] & ~x[0]) | (x[2] & x[3] & ~x[1]) | (~x[2] & ~x[3] & (x[0] ^ x[1]))

// Step 3: Implement the simplified Boolean expression in Verilog

assign f = (x[2] & ~x[3] & ~x[0]) | 
           (x[2] & x[3] & ~x[1]) | 
           (~x[2] & ~x[3] & (x[0] ^ x[1]));

endmodule