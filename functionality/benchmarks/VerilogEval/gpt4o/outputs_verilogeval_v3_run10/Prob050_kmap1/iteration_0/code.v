module TopModule (
    input a,
    input b,
    input c,
    output out
);

    // Step 1: Declare intermediate wires for logical operations
    wire ac; // Intermediate wire for a term involving 'a' and 'c'
    wire bc; // Intermediate wire for a term involving 'b' and 'c'

    // Step 2: Implement logical expression components
    // bc = b & c
    assign bc = b & c;

    // Step 3: Combine the terms using OR operation
    // out = a | bc
    assign out = a | bc;

endmodule