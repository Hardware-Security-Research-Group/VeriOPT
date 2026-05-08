module TopModule(
    input in,    // Step 1: Define the input port 'in'
    output out   // Step 2: Define the output port 'out'
);

// Step 3: Implement the NOT gate logic using an assign statement
assign out = ~in; // 'out' is the logical negation of 'in'

// Step 4: End the module
endmodule