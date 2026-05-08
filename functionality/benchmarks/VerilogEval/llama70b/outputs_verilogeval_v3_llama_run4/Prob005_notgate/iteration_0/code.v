// Step 1: Define the module interface
// Define the module name as 'TopModule'
module TopModule(
    // Declare the input port 'in' as a 1-bit input
    input in,
    // Declare the output port 'out' as a 1-bit output
    output out
);

    // Step 2: Implement the NOT gate logic
    // Use a simple assignment statement to assign the inverse of the input 'in' to the output 'out'
    // Step 3: Write the Verilog code
    // Use the 'assign' keyword to assign the output 'out' to the inverse of the input 'in'
    // Use the '~' operator to invert the input 'in'
    assign out = ~in; // Assign the output 'out' to the inverse of the input 'in'

endmodule