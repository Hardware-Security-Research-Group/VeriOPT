module TopModule(
    input [5:0] y,  // Current state (one-hot encoded)
    input w,        // Input signal
    output reg Y1,  // Output for state flip-flop y[1]
    output reg Y3   // Output for state flip-flop y[3]
);

// State Parameters
parameter A = 6'b000001; // State A
parameter B = 6'b000010; // State B
parameter C = 6'b000100; // State C
parameter D = 6'b001000; // State D
parameter E = 6'b010000; // State E
parameter F = 6'b100000; // State F

always @(*) begin
    // Default assignments to ensure outputs are only set when required
    Y1 = 1'b0;
    Y3 = 1'b0;

    // Revised State Transition Logic for Y1 and Y3
    case (y)
        A: begin
            if (w) Y1 = 1'b1; // Fix: Transition from A to B
        end
        B: begin
            if (w) Y1 = 1'b1; // Fix: Transition from B to C
            else Y3 = 1'b1;   // Fix: Transition from B to D
        end
        C: begin
            if (!w) Y3 = 1'b1; // Fix: Transition from C to D
        end
        D: begin
            if (w) Y1 = 1'b0;  // Fix: Transition from D to F
            else Y3 = 1'b0;    // Fix: Transition from D to A
        end
        E: begin
            if (!w) Y3 = 1'b1; // Fix: Transition from E to D
        end
        F: begin
            if (w) Y1 = 1'b1; // Fix: Transition from F to C
            else Y3 = 1'b1;   // Fix: Transition from F to D
        end
        default: begin
            // Handle unexpected or non-one-hot inputs safely
            Y1 = 1'b0; // Fix: Ensure safe outputs for unexpected states
            Y3 = 1'b0; // Fix: Ensure safe outputs for unexpected states
        end
    endcase
end

endmodule