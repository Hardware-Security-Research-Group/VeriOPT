module TopModule(
    input a,     // Step 1b: Define input port 'a'
    input b,     // Step 1b: Define input port 'b'
    output out   // Step 1c: Define output port 'out'
);

// Step 2: Implement the AND Logic
// Step 2a: Use an assign statement to perform the AND operation
assign out = a & b; // Step 2b: Assign the result of 'a & b' to 'out'

endmodule