// Step 1: Define the module and its ports
module TopModule(
    input  in,  // input port 'in' as a 1-bit input
    output out   // output port 'out' as a 1-bit output
);

// Step 2: Implement the NOT gate logic
// Use a simple assignment statement to assign the inverse of the input 'in' to the output 'out'
// The logic for a NOT gate is straightforward: when the input is 0, the output is 1, and when the input is 1, the output is 0
assign out = ~in;  // assign the inverse of 'in' to 'out'

// No need for any additional logic or always blocks for a simple NOT gate

endmodule