// Step 1: Declare the module TopModule with input ports a and b, and output port out
module TopModule (
    input a,  // input port a
    input b,  // input port b
    output out // output port out
);

// Step 2: Implement the XNOR logic
// XNOR logic: out is 1 when a and b are the same
// This can be implemented using the equality operator (==) or the XOR and NOT operators
// Here, we'll use the equality operator and assign directly to out
// Step 3: Assign the output
assign out = (a == b); // assign the XNOR output to the out port

endmodule