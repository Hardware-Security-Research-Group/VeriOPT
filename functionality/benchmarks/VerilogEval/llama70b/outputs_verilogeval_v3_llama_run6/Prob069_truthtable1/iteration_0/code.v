// Step 1: Analyze the Truth Table
// Analyzing the given truth table to understand the relationship between the inputs (x3, x2, x1) and the output (f)

// Step 2: Identify the Logic Function
// Identified the logic function that implements the given truth table: f = (x2) || (x1 && x3)

// Step 3: Write the Verilog Module
module TopModule (
    input x3,
    input x2,
    input x1,
    output f
);

// Step 4: Implement the Logic Function
// Implementing the logic function using Verilog syntax
assign f = (x2) || (x1 && x3); // Implementing the logic function

// Step 5: Simplify the Logic Function (Optional)
// The logic function is already simplified, no further simplification needed

endmodule