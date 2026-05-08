module TopModule (
    input a,     // Step 1: Define input port 'a'
    input b,     // Step 1: Define input port 'b'
    input sel,   // Step 1: Define input port 'sel'
    output out   // Step 1: Define output port 'out'
);

    // Step 2: Implement the multiplexer logic
    assign out = sel ? b : a;  // If 'sel' is 1, output 'b'; if 'sel' is 0, output 'a'

endmodule // Step 3: End the module