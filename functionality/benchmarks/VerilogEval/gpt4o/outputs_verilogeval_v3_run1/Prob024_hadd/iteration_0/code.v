module TopModule(
    input a,   // Step 1: Declare input port a
    input b,   // Step 1: Declare input port b
    output sum,  // Step 1: Declare output port sum
    output cout  // Step 1: Declare output port cout
);

// Step 2: Implement the Sum Logic
// Use XOR operation to calculate the sum of inputs a and b
assign sum = a ^ b;

// Step 3: Implement the Carry-Out Logic
// Use AND operation to calculate the carry-out of inputs a and b
assign cout = a & b;

endmodule