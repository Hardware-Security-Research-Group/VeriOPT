// Step 1: Declare the module
module TopModule(
    // Step 1a: Define the input port 'in' as a 1-bit signal
    input in,
    // Step 1b: Define the output port 'out' as a 1-bit signal
    output out
);

// Step 2: Combination logic
// Step 2a: Use a simple assignment statement to assign the value of 'in' to 'out'
assign out = in; // Assign the value of 'in' to 'out' combinationally

endmodule