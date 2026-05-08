module TopModule (
    input a,   // Step 1: Declare the input port 'a'
    input b,   // Step 1: Declare the input port 'b'
    output out // Step 1: Declare the output port 'out'
);

// Step 2: Implement the AND gate logic
// Perform AND operation on inputs 'a' and 'b' and assign the result to 'out'
assign out = a & b;

endmodule // Step 3: End of module