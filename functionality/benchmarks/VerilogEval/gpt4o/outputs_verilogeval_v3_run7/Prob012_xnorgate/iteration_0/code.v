module TopModule(
    input a,   // Step 2: Define input ports 'a'
    input b,   // Step 2: Define input ports 'b'
    output out // Step 2: Define output port 'out'
);

    // Step 3: Implement the XNOR Logic
    // Perform the XOR operation and then invert the result for XNOR
    assign out = ~(a ^ b);

    // Step 4: Output Assignment is achieved through the assign statement above

endmodule