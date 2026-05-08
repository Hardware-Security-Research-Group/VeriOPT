module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

    // Step 2: Implement the logic for 'f' using the Boolean expression
    // f = (~x3 & x2) | (x3 & x1)
    assign f = (~x3 & x2) | (x3 & x1);

endmodule