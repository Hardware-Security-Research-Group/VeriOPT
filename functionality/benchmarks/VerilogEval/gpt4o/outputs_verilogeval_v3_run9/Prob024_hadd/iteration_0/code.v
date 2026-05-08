module TopModule (
    input a,       // Step 1: Define input port 'a'
    input b,       // Step 1: Define input port 'b'
    output sum,    // Step 1: Define output port 'sum'
    output cout    // Step 1: Define output port 'cout'
);

// Step 2: Implement XOR for sum
assign sum = a ^ b;  // Calculate sum as XOR of 'a' and 'b'

// Step 3: Implement AND for cout
assign cout = a & b;  // Calculate carry-out as AND of 'a' and 'b'

endmodule