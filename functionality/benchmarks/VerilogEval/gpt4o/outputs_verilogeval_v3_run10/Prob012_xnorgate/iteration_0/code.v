module TopModule(
    input a,     // Step 1: Declare input 'a'
    input b,     // Step 1: Declare input 'b'
    output out   // Step 1: Declare output 'out'
);

// Step 2: Implement the XNOR Logic
// Use the bitwise XNOR operator to compute the output
assign out = a ~^ b; // XNOR operation: Output is 1 if inputs are the same

endmodule