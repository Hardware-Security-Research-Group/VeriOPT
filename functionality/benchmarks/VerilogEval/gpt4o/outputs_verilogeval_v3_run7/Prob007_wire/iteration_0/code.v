module TopModule (
    input in,     // Step 1: Declare the input port 'in'
    output out    // Step 1: Declare the output port 'out'
);

// Step 2: Implement wire-like behavior by directly connecting 'in' to 'out'
assign out = in;

endmodule // Step 3: End of module declaration