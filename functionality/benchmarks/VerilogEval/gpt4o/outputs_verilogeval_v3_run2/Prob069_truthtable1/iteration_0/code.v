module TopModule (
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 2: Implement the Boolean Expression
    // Deriving the expression for f: 
    // f = (~x3 & x2 & ~x1) | (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (x3 & x2 & x1)
    
    // Step 3: Assign the Output
    assign f = (~x3 & x2 & ~x1) |  // Case: 010
               (~x3 & x2 & x1)  |  // Case: 011
               (x3 & ~x2 & x1)  |  // Case: 101
               (x3 & x2 & x1);     // Case: 111

endmodule