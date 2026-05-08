// Step 1: Declare the module 'TopModule' with the specified input and output ports
module TopModule (
    input a,     // Input port 'a'
    input b,     // Input port 'b'
    output out   // Output port 'out'
);

// Step 2: Implement the XNOR functionality using the inputs 'a' and 'b'
// Step 3: Assign the result to the output 'out'
assign out = ~(a ^ b); // XNOR operation using bitwise negation of XOR

endmodule