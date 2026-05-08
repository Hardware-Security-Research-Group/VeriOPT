// Implementation Step 1: Understand the Truth Table
// The truth table has 3 input ports (x3, x2, x1) and 1 output port (f)
// The output (f) is 1 for the following input combinations: (x3, x2, x1) = (0, 1, 0), (0, 1, 1), (1, 0, 1), (1, 1, 1)

// Implementation Step 2: Identify the Logic Pattern
// The output (f) is 1 when (x2 == 1 && x3 == 0) || (x1 == 1 && x3 == 1)

// Implementation Step 3: Determine the Logic Expression
// The logic expression for the output (f) is: f = (x2 && !x3) || (x1 && x3)

// Implementation Step 4: Implement the Logic Expression
// Implementation Step 5: Declare the Module
module TopModule(
    input x3, 
    input x2, 
    input x1, 
    output f
);

// Implementation Step 6: Assign the Output
// Assign the output port (f) based on the implemented logic expression
assign f = (x2 && ~x3) || (x1 && x3);

endmodule