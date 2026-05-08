// Step 1: Module Declaration
module TopModule(
    // Step 1a: Declare the input port 'in' as a 1-bit input
    input in,
    // Step 1b: Declare the output port 'out' as a 1-bit output
    output out
);

// Step 2: Wire-like Behavior
// Step 2a: Use a continuous assignment statement to assign the value of 'in' to 'out'
assign out = in; // This is a wire-like connection, where 'out' is directly connected to 'in'

endmodule