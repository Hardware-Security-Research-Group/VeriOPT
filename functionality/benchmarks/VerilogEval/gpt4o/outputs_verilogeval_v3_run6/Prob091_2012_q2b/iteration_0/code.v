module TopModule(
    input [5:0] y,  // Current state (one-hot encoded)
    input w,        // Input signal
    output Y1,      // Output for state flip-flop y[1]
    output Y3       // Output for state flip-flop y[3]
);

// State Parameters
parameter A = 6'b000001; // State A
parameter B = 6'b000010; // State B
parameter C = 6'b000100; // State C
parameter D = 6'b001000; // State D
parameter E = 6'b010000; // State E
parameter F = 6'b100000; // State F

// Step 2: Define State Transition Logic and Step 3: Derive Output Logic
assign Y1 = (y == A && w) ||  // Transition from A to B
            (y == B && w) ||  // Transition from B to C
            (y == F && w);    // Transition from F to C

assign Y3 = (y == B && !w) || // Transition from B to D
            (y == C && !w) || // Transition from C to D
            (y == D && !w) || // Transition from D to A
            (y == E && !w) || // Transition from E to D
            (y == F && !w);   // Transition from F to D

endmodule