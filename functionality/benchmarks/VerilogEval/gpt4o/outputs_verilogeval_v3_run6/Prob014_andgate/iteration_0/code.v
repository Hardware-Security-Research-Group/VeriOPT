module TopModule(
    input a,    // Step 1: Declare input port 'a'
    input b,    // Step 1: Declare input port 'b'
    output out  // Step 1: Declare output port 'out'
);

// Step 2: Implement the AND gate logic
assign out = a & b; // Perform AND operation on inputs 'a' and 'b', assign result to 'out'

endmodule // Step 3: End of module