module TopModule (
    input [99:0] in,     // Step 1a, 2a: Declare input port 'in' as a 100-bit vector
    output out_and,      // Step 1b, 2b: Declare output port 'out_and'
    output out_or,       // Step 1b, 2b: Declare output port 'out_or'
    output out_xor       // Step 1b, 2b: Declare output port 'out_xor'
);

    // Step 3a: Implement the logic for the 100-input AND gate
    assign out_and = &in;  // Step 3b: Assign result to 'out_and'

    // Step 4a: Implement the logic for the 100-input OR gate
    assign out_or = |in;   // Step 4b: Assign result to 'out_or'

    // Step 5a: Implement the logic for the 100-input XOR gate
    assign out_xor = ^in;  // Step 5b: Assign result to 'out_xor'

endmodule