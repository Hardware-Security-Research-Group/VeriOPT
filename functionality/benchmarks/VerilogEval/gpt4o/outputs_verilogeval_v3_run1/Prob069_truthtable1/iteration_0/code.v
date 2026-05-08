// Step 1: Module Declaration
module TopModule (
    input x3,      // Input x3
    input x2,      // Input x2
    input x1,      // Input x1
    output f       // Output f
);

// Step 3: Derive Boolean Expression
// f = (~x3 & x2) | (x3 & x1)
// This is the Boolean expression derived from the truth table

// Step 4: Implement the Logic in Verilog
// Using logical operators to implement the Boolean expression
assign f = (~x3 & x2) | (x3 & x1);

endmodule