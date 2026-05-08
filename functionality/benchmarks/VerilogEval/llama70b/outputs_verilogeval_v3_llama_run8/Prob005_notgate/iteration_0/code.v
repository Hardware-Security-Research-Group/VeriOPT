// Step 1: Define the Module Interface
// Define the module name as TopModule
module TopModule(
    // Declare the input port 'in' as a one-bit input
    input in,
    // Declare the output port 'out' as a one-bit output
    output out
);

// Step 2: Implement the NOT Gate Logic
// Use a simple assignment statement to assign the inverse of the input 'in' to the output 'out'
// Step 3: Write the Module Code
// Write the Verilog code for the TopModule using the steps defined above
assign out = ~in; // Implement the NOT gate logic

endmodule