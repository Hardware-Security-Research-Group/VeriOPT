module TopModule (
    input [5:0] y, // 6-bit input representing the state
    input w,       // Input signal
    output Y2,     // Output corresponding to y[1]
    output Y4      // Output corresponding to y[3]
);

    // Implementation of Next-State Logic for Y2 (corresponding to y[1])
    // Y2 is derived from the state transitions involving y[1]
    // From the derived logic:
    // Y2 corresponds to the next state for y[1]
    assign Y2 = (y[0] & ~w) | (y[5] & ~w); // Fixed: Changed output name from Y1 to Y2
    
    // Implementation of Next-State Logic for Y4 (corresponding to y[3])
    // Y4 is derived from the state transitions involving y[3]
    // From the derived logic:
    // Y4 corresponds to the next state for y[3]
    assign Y4 = (y[2] & w) | (y[4] & w) | (y[5] & w) | (y[1] & w); // Fixed: Changed output name from Y3 to Y4

endmodule