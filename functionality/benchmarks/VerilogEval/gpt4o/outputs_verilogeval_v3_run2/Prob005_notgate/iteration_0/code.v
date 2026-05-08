// Step 1: Declare the module named 'TopModule'
module TopModule (
    input in,   // Step 2: Define the input port 'in'
    output out  // Step 2: Define the output port 'out'
);

// Step 3: Implement the NOT gate logic
assign out = ~in;  // The output 'out' is the inverted value of the input 'in'

// Step 4: End the module
endmodule