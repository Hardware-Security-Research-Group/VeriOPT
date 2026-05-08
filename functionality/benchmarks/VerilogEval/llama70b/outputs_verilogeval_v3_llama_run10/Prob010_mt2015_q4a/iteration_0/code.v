// Step 1: Define the module interface
// Define the module name as 'TopModule'
module TopModule(
    // Declare the input ports 'x' and 'y' as 1-bit signals
    input x,
    input y,
    // Declare the output port 'z' as a 1-bit signal
    output z
);

// Step 2: Implement the boolean function
// Step 3: Write the Verilog code
// Use the assign statement to implement the boolean function
// Use the ^ and & operators to compute the result of the boolean function
assign z = (x ^ y) & x; // Implement the boolean function z = (x^y) & x

endmodule