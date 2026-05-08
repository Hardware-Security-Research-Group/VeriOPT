module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 4: Implement the Logic
    // The derived Boolean expression is: f = (~x3 & x2) | (x1 & x3)

    // Step 5: Code Structure
    // Continuous assignment to implement the logic
    assign f = (~x3 & x2) | (x1 & x3);

endmodule