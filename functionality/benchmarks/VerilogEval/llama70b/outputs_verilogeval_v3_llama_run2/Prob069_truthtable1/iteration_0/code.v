// Step 5: Declare the module and ports
module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

// Step 1: Determine the logic function
// Analyze the truth table to determine the logic function that needs to be implemented
// Based on the truth table, the output f is 1 when:
//   + x2 is 1 and x1 is 0 or 1 (rows 3, 4, 8)
//   + x3 is 1 and x1 is 1 (row 8)
//   + x3 is 1 and x2 is 0 and x1 is 1 (row 6)

// Step 2: Write the logic equation
// Based on the analysis in step 1, write the logic equation for the output f
// The logic equation can be written as: f = (x2 && (x1 || !x1)) || (x3 && x1 && !x2) || (x3 && x1 && x2)
// However, we can simplify this equation by noticing that (x1 || !x1) is always true
// So, the equation simplifies to: f = x2 || (x3 && x1)

// Step 3: Simplify the logic equation
// Simplify the logic equation to reduce the number of gates required
// The simplified logic equation can be written as: f = (x2 || (x3 && x1))

// Step 4: Implement the logic equation in Verilog
// Write the Verilog code to implement the simplified logic equation
assign f = (x2 || (x3 && x1)); // Implement the simplified logic equation

endmodule