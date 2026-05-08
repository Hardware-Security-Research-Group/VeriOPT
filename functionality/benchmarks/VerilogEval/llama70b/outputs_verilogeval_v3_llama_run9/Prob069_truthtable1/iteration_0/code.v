// Step 1: Analyze the truth table to identify the output (f) for each combination of inputs (x3, x2, x1)
// Step 2: Determine the logic expression that represents the output (f) in terms of the inputs (x3, x2, x1)
// The logic expression is: f = (x2 & ~x3) | (x1 & x3) | (x2 & x1 & x3)
module TopModule(
    input x3,
    input x2,
    input x1,
    output f
);

// Step 3: Write the Verilog code for the TopModule, including the input and output ports
// Step 4: Use the logic expression from step 2 to implement the combinational circuit in the Verilog code
assign f = (x2 & ~x3) | (x1 & x3) | (x2 & x1 & x3);

// Step 5: Ensure that the module name is 'TopModule' and that all input and output ports are one bit unless otherwise specified
// This is already done in the module declaration above

endmodule