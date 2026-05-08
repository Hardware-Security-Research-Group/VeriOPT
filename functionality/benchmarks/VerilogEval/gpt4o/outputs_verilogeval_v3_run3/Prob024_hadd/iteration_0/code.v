// Implementing a Half Adder in Verilog

// Step 1: Declare the module named 'TopModule'
// Define the input and output ports as specified
module TopModule(
    input a,      // Input bit a
    input b,      // Input bit b
    output sum,   // Output bit sum
    output cout   // Output bit cout (carry out)
);

// Step 2: Implement the Half Adder Logic
// The sum is the result of a XOR b
assign sum = a ^ b;  // Bitwise XOR operation for sum

// The cout is the result of a AND b
assign cout = a & b; // Bitwise AND operation for cout (carry out)

endmodule // End of module TopModule