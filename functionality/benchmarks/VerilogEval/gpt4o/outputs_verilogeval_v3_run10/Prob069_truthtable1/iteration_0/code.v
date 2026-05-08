module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 2: Implement the Logic
    // The derived boolean expression is:
    // f = (~x3 & x2 & ~x1) | (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (x3 & x2 & x1)
    assign f = (~x3 & x2 & ~x1) | 
               (~x3 & x2 & x1) | 
               (x3 & ~x2 & x1) | 
               (x3 & x2 & x1);

    // Step 3: The result of the expression is assigned to the output f
endmodule