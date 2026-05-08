// Step 1: Declare the module named 'TopModule' with the specified input and output ports.
module TopModule (
    input in,   // Input port
    output out  // Output port
);

// Step 2: Implement the NOT gate logic using the 'not' operator.
assign out = ~in;  // Assign the inverted value of 'in' to 'out'.

// Step 3: Properly end the module definition.
endmodule