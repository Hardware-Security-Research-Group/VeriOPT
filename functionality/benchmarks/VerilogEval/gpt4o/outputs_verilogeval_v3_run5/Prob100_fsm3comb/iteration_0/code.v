module TopModule (
    input wire in,
    input wire [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

    // Step 2: Define state encoding using parameters
    parameter A = 2'b00;
    parameter B = 2'b01;
    parameter C = 2'b10;
    parameter D = 2'b11;

    // Step 3: Implement the combinational logic for state transition and output
    always @(*) begin
        // Substep 3a: Use a case statement to handle the current state
        case (state)
            // Substep 3b: State A transitions
            A: begin
                if (in == 0)
                    next_state = A; // Remain in state A
                else
                    next_state = B; // Transition to state B
                out = 0; // Substep 3c: Output for state A
            end

            // Substep 3b: State B transitions
            B: begin
                if (in == 0)
                    next_state = C; // Transition to state C
                else
                    next_state = B; // Remain in state B
                out = 0; // Substep 3c: Output for state B
            end

            // Substep 3b: State C transitions
            C: begin
                if (in == 0)
                    next_state = A; // Transition to state A
                else
                    next_state = D; // Transition to state D
                out = 0; // Substep 3c: Output for state C
            end

            // Substep 3b: State D transitions
            D: begin
                if (in == 0)
                    next_state = C; // Transition to state C
                else
                    next_state = B; // Transition to state B
                out = 1; // Substep 3c: Output for state D
            end

            // Default case to handle unexpected states
            default: begin
                next_state = A; // Default to state A
                out = 0; // Default output
            end
        endcase
    end
endmodule