module TopModule (
    input x3,
    input x2,
    input x1,
    output f
);

// Step 3: Simplified Boolean Expression
// f = x2 & ~x3 + x1 & (x3 | ~x2)

// Step 4: Implement the Module in Verilog

// Intermediate wires to hold logic results
wire term1, term2, not_x3, not_x2;

// Calculate negations
assign not_x3 = ~x3;
assign not_x2 = ~x2;

// Calculate terms for the expression
assign term1 = x2 & not_x3;
assign term2 = x1 & (x3 | not_x2);

// Final output based on simplified Boolean expression
assign f = term1 | term2;

endmodule