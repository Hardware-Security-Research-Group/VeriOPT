module TopModule(
    input a,    // Input bit a
    input b,    // Input bit b
    output sum, // Output bit for the sum
    output cout // Output bit for the carry-out
);

// Step 2a: Implement the logic for sum using XOR operation
// Sum = a XOR b
assign sum = a ^ b;

// Step 2b: Implement the logic for carry-out using AND operation
// Cout = a AND b
assign cout = a & b;

endmodule