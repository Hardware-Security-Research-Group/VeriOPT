module TopModule (
    input a,     // Input bit 'a'
    input b,     // Input bit 'b'
    output sum,  // Output bit 'sum'
    output cout  // Output bit 'cout'
);

// Step 2: Logic for Sum and Carry-Out

// 2a. Implement the sum logic using an XOR gate.
// The sum is the XOR of inputs 'a' and 'b'.
assign sum = a ^ b;

// 2b. Implement the carry-out logic using an AND gate.
// The carry-out is the AND of inputs 'a' and 'b'.
assign cout = a & b;

endmodule