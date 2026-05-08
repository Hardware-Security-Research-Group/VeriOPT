module TopModule (
    input a,       // Input bit a
    input b,       // Input bit b
    output sum,    // Output bit for sum
    output cout    // Output bit for carry-out
);

// Step 2: Implement the Sum Logic
// The sum of a half adder is calculated using the XOR operation on inputs a and b.
assign sum = a ^ b; // sum = a XOR b

// Step 3: Implement the Carry-Out Logic
// The carry-out of a half adder is calculated using the AND operation on inputs a and b.
assign cout = a & b; // cout = a AND b

endmodule