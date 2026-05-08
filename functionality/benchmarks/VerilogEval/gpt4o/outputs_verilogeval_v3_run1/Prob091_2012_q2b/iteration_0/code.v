module TopModule (
    input [5:0] y,   // 6-bit input representing the current state
    input w,         // 1-bit input
    output Y1,       // Output for state transition to B
    output Y3        // Output for state transition to D
);

    // State encoding using one-hot representation
    localparam A = 6'b000001;
    localparam B = 6'b000010;
    localparam C = 6'b000100;
    localparam D = 6'b001000;
    localparam E = 6'b010000;
    localparam F = 6'b100000;

    // Implementation Step 3: Derive the logic for output Y1
    // Y1 should be active when transitioning to state B
    assign Y1 = (y == A) && w;

    // Implementation Step 4: Derive the logic for output Y3
    // Y3 should be active when transitioning to state D
    assign Y3 = ((y == B) && !w) || 
                ((y == C) && !w) || 
                ((y == E) && !w) || 
                ((y == F) && !w);

endmodule