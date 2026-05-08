module TopModule (
    input a,    // Step 1: Define input port 'a'
    input b,    // Step 1: Define input port 'b'
    output out  // Step 1: Define output port 'out'
);

// Step 2: Implement the XNOR logic
assign out = ~(a ^ b);  // out is assigned the result of a XNOR b

endmodule  // Step 3: End of module declaration