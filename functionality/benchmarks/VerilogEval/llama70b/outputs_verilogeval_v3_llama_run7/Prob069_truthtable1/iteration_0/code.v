// Step 1: Analyze the Truth Table
// The truth table is analyzed to understand the relationship between the input ports (x3, x2, x1) and the output port (f).

// Step 2: Identify the Combinational Logic
// The combinational logic required to implement the truth table is identified.

// Step 3: Determine the Logic Expression
// The logic expression that represents the output (f) in terms of the inputs (x3, x2, x1) is determined.
// The expression is: f = (x2 && !x3) || (x1 && x3)

// Step 4: Implement the Logic Expression in Verilog
// The logic expression is implemented in Verilog using the appropriate operators (e.g., &&, ||, !) and assigned to the output port (f).
module TopModule(
    input x3,  // Input port x3
    input x2,  // Input port x2
    input x1,  // Input port x1
    output f   // Output port f
);

// Step 5: Write the TopModule
// The TopModule is written with the specified interface (input x3, x2, x1, and output f) and the logic expression is implemented.
assign f = (x2 && !x3) || (x1 && x3);  // Implement the logic expression

endmodule