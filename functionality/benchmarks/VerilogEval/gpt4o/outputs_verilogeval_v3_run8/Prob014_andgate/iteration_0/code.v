module TopModule (
    input a,    // Step 2a: Define input port 'a' as 1-bit input
    input b,    // Step 2a: Define input port 'b' as 1-bit input
    output out  // Step 2b: Define output port 'out' as 1-bit output
);

// Step 3a: Implement the AND logic
assign out = a & b;  // Step 3b: Assign the result of AND operation to 'out'

endmodule  // Step 4a: End the module definition