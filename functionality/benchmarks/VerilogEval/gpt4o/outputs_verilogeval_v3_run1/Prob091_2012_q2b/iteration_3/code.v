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

    // Simplification: Directly derive output logic based on state transitions

    // Y1 should be active when transitioning to state B
    // This occurs when the current state is A and input w is 1
    assign Y1 = (y == A) && w;

    // Y3 should be active when transitioning to state D
    // This occurs when the current state is B, C, E, or F and input w is 0
    assign Y3 = ((y == B) && !w) || 
                ((y == C) && !w) || 
                ((y == E) && !w) || 
                ((y == F) && !w);

endmodule