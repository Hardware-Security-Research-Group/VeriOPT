// Step 1: Define the module and its ports
module TopModule(
    input a, // input port a
    input b, // input port b
    output sum, // output port sum
    output cout // output port cout
);

// Step 2: Determine the logic for the sum output
// The sum output should be 1 when either a or b is 1, but not both
// This can be implemented using an XOR gate
// Step 3: Determine the logic for the cout output
// The cout output should be 1 when both a and b are 1
// This can be implemented using an AND gate

// Step 4: Implement the logic using Verilog
// Use the XOR operator (^) to implement the sum logic
// Use the AND operator (&) to implement the cout logic
// Step 5: Write the Verilog code
// Write the module declaration with the input and output ports
// Write the logic for the sum and cout outputs using the XOR and AND operators
assign sum = a ^ b; // XOR operator (^) for sum
assign cout = a & b; // AND operator (&) for cout

endmodule