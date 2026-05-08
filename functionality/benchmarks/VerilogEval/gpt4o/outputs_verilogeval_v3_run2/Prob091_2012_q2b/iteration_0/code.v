module TopModule (
    input [5:0] y,  // 6-bit state input
    input w,        // 1-bit input
    output Y1,      // Output corresponding to the input of state flip-flop y[1]
    output Y3       // Output corresponding to the input of state flip-flop y[3]
);

    // Implementation of Y1
    // Step 2: Derive logic for Y1
    // Y1 = y[0] & w, since the transition to state B occurs from state A with input w = 1.
    assign Y1 = y[0] & w;

    // Implementation of Y3
    // Step 3: Derive logic for Y3
    // Y3 = (y[1] & ~w) | (y[2] & ~w) | (y[5] & ~w)
    // Transition to state D occurs in the following cases:
    // - From B to D: y[1] is 1 and w is 0
    // - From C to D: y[2] is 1 and w is 0
    // - From F to D: y[5] is 1 and w is 0
    assign Y3 = (y[1] & ~w) | (y[2] & ~w) | (y[5] & ~w);

endmodule