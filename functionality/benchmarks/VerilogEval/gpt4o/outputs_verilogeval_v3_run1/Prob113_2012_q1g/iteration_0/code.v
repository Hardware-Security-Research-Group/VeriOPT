module TopModule (
    input [3:0] x,
    output f
);

    // Step 1: Identify Groups of 1s and derive Boolean expression.
    // Step 2: Implement the simplified Boolean expression.

    // Simplified Expression: 
    // f = (x[2]'x[3]') + (x[2]x[3]) + (x[2]x[3]')
    
    // Implementing the above logic using logical operators in Verilog.
    assign f = (~x[2] & ~x[3]) | (x[2] & x[3]) | (x[2] & ~x[3]);

endmodule