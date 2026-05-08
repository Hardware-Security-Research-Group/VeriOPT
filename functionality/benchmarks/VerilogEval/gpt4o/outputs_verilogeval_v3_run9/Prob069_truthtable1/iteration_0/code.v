module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 2: Logical Expression Implementation
    // Implement the logic derived from the truth table:
    // f = (NOT x3 AND x2) OR (x3 AND x1)
    wire not_x3, and1, and2;
    
    // Calculate NOT x3
    assign not_x3 = ~x3;
    
    // Calculate (NOT x3 AND x2)
    assign and1 = not_x3 & x2;
    
    // Calculate (x3 AND x1)
    assign and2 = x3 & x1;
    
    // Step 3: Assign Output
    // Assign the result of the logical expression to the output f
    assign f = and1 | and2;

endmodule