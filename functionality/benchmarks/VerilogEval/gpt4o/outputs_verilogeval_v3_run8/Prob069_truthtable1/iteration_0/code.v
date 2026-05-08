module TopModule (
    input x3,
    input x2,
    input x1,
    output f
);

// Step 2: Analyze the truth table and derive the logic expression
// From the truth table, we derived the following expression for f:
// f = (~x3 & x2) | (x3 & ~x2 & x1) | (x3 & x2 & x1)

// Step 3: Implement the logic using basic gates
assign f = (~x3 & x2) | (x3 & ~x2 & x1) | (x3 & x2 & x1);

endmodule