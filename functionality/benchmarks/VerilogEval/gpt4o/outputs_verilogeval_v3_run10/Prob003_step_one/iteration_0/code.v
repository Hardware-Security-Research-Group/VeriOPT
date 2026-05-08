// Step 1: Declare the Module
module TopModule(
    // Step 1b: Declare the output port named 'one'
    output one
);

// Step 2: Assign the Output
// Step 2a: Use an 'assign' statement to drive the output port 'one' with a constant value of logic high ('1')
assign one = 1'b1;

// Step 3: End the Module
// Step 3a: Properly end the module with the 'endmodule' keyword
endmodule