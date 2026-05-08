module TopModule (
    input [5:0] y,  // Current state in one-hot encoding
    input w,        // Input signal
    output reg Y1,  // Output for state flip-flop y[1]
    output reg Y3   // Output for state flip-flop y[3]
);

    // Define parameters for one-hot encoding of states
    parameter STATE_A = 6'b000001; // State A
    parameter STATE_B = 6'b000010; // State B
    parameter STATE_C = 6'b000100; // State C
    parameter STATE_D = 6'b001000; // State D
    parameter STATE_E = 6'b010000; // State E
    parameter STATE_F = 6'b100000; // State F

    // Combinational logic to determine next state inputs (Y1 and Y3)
    always @(*) begin
        // Default outputs are 0 unless specified otherwise
        Y1 = 0;
        Y3 = 0;

        // Logic for output Y1 based on FSM transition
        // Transition to B happens from A with w=1
        if (y == STATE_A && w == 1) begin
            Y1 = 1;
        end

        // Logic for output Y3 based on FSM transition
        // Transition to D happens from B with w=0, C with w=0, E with w=0, F with w=0
        if ((y == STATE_B && w == 0) ||
            (y == STATE_C && w == 0) ||
            (y == STATE_E && w == 0) ||
            (y == STATE_F && w == 0)) begin
            Y3 = 1;
        end

        // Additional check for valid one-hot state
        // This ensures that outputs are only set for valid one-hot encoded states
        if ((y != STATE_A) && (y != STATE_B) && (y != STATE_C) &&
            (y != STATE_D) && (y != STATE_E) && (y != STATE_F)) begin
            Y1 = 0;
            Y3 = 0;
        end
    end

endmodule