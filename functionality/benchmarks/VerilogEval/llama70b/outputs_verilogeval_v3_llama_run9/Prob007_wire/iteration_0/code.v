// Step 1: Declare the module
module TopModule(
    // Declare input port 'in' as a one-bit signal
    input in,
    // Declare output port 'out' as a one-bit signal
    output out
);

// Step 2: Implement the wire behavior
// The module should behave like a wire, meaning the output 'out' should be directly connected to the input 'in'
// This can be achieved using a simple assignment statement
// Step 3: Write the module code
assign out = in; // Directly assign the input 'in' to the output 'out'

endmodule