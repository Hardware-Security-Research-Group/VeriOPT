module TopModule (
    input a,          // Input a
    input b,          // Input b
    output sum,       // Output sum
    output cout       // Output carry-out
);

// Step 1: Declare the module TopModule with input and output ports
// This step is already done in the module definition above

// Step 2: Implement the logic for the sum output using XOR gate
assign sum = a ^ b; // sum is the XOR of inputs a and b

// Step 3: Implement the logic for the carry-out output using AND gate
assign cout = a & b; // cout is the AND of inputs a and b

endmodule