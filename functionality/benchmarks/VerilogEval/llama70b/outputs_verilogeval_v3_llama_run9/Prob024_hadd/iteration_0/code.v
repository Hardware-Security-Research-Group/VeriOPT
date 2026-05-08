// Step 1: Define the module and its ports
module TopModule(
    input  a,  // input port a
    input  b,  // input port b
    output sum, // output port sum
    output cout // output port cout
);

// Step 2: Determine the half adder logic
// The sum bit should be calculated as the XOR of a and b
// The carry-out bit should be calculated as the AND of a and b

// Step 3: Implement the half adder logic in Verilog
// Use the XOR operator (^) to calculate the sum bit
// Use the AND operator (&) to calculate the carry-out bit
assign sum = a ^ b;  // Calculate the sum bit using XOR
assign cout = a & b;  // Calculate the carry-out bit using AND

// Step 4: Write the Verilog code for the half adder
// The above assign statements complete the implementation of the half adder

endmodule