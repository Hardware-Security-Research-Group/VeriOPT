module TopModule (
    input a,    // Step 2a: Define input port 'a' as a one-bit signal
    input b,    // Step 2a: Define input port 'b' as a one-bit signal
    output out  // Step 2b: Define output port 'out' as a one-bit signal
);

    // Step 3a: Implement the NOR gate logic
    // Step 4a: Assign the result of the NOR operation to the output port 'out'
    assign out = ~(a | b);

endmodule