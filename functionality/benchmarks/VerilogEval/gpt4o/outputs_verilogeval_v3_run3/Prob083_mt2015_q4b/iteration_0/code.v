module TopModule (
    input x,
    input y,
    output z
);

// Logical Expression: z = (~x & ~y) | (x & y)
// Step 1: Implement the logical expression using Verilog operators
// - Use bitwise NOT (~) for negation
// - Use bitwise AND (&) for conjunction
// - Use bitwise OR (|) for disjunction

// Step 2: Assign the result of the logical expression to the output z
assign z = (~x & ~y) | (x & y);

endmodule