module TopModule (
    input wire in,
    input wire [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

    // Parameters for one-hot state encoding
    parameter STATE_A = 4'b0001;
    parameter STATE_B = 4'b0010;
    parameter STATE_C = 4'b0100;
    parameter STATE_D = 4'b1000;

    // Implementation of state transition logic
    always @(*) begin
        case (state)
            STATE_A: begin
                // If current state is A, determine next state based on input
                if (in == 0)
                    next_state = STATE_A; // Remain in state A
                else
                    next_state = STATE_B; // Transition to state B
            end

            STATE_B: begin
                // If current state is B, determine next state based on input
                if (in == 0)
                    next_state = STATE_C; // Transition to state C
                else
                    next_state = STATE_B; // Remain in state B
            end

            STATE_C: begin
                // If current state is C, determine next state based on input
                if (in == 0)
                    next_state = STATE_A; // Transition to state A
                else
                    next_state = STATE_D; // Transition to state D
            end

            STATE_D: begin
                // If current state is D, determine next state based on input
                if (in == 0)
                    next_state = STATE_C; // Transition to state C
                else
                    next_state = STATE_B; // Transition to state B
            end

            default: begin
                // Default case to handle unexpected states
                next_state = STATE_A;
            end
        endcase
    end

    // Implementation of output logic
    always @(*) begin
        case (state)
            STATE_A, STATE_B, STATE_C: out = 0; // Set output to 0 for states A, B, C
            STATE_D: out = 1; // Set output to 1 for state D
            default: out = 0; // Default output
        endcase
    end

endmodule