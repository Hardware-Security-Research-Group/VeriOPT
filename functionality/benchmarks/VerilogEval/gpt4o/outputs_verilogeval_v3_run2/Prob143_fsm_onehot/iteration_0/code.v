module TopModule (
    input wire in,
    input wire [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 2: State Transition Logic
    always @(*) begin
        // Initialize next_state to all zeros
        next_state = 10'b0000000000;
        
        // Initialize outputs to zero
        out1 = 0;
        out2 = 0;
        
        // State transition logic based on current state and input
        case (1'b1) // Check which state is active
            state[0]: begin // S0
                if (in) next_state[1] = 1'b1; // Transition to S1
                else next_state[0] = 1'b1; // Remain in S0
            end
            state[1]: begin // S1
                if (in) next_state[2] = 1'b1; // Transition to S2
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[2]: begin // S2
                if (in) next_state[3] = 1'b1; // Transition to S3
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[3]: begin // S3
                if (in) next_state[4] = 1'b1; // Transition to S4
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[4]: begin // S4
                if (in) next_state[5] = 1'b1; // Transition to S5
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[5]: begin // S5
                if (in) next_state[6] = 1'b1; // Transition to S6
                else next_state[8] = 1'b1; // Transition to S8
            end
            state[6]: begin // S6
                if (in) next_state[7] = 1'b1; // Transition to S7
                else next_state[9] = 1'b1; // Transition to S9
            end
            state[7]: begin // S7
                out2 = 1; // Set out2 as per state machine
                if (in) next_state[7] = 1'b1; // Remain in S7
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[8]: begin // S8
                out1 = 1; // Set out1 as per state machine
                if (in) next_state[1] = 1'b1; // Transition to S1
                else next_state[0] = 1'b1; // Transition to S0
            end
            state[9]: begin // S9
                out1 = 1; // Set out1 as per state machine
                out2 = 1; // Set out2 as per state machine
                if (in) next_state[1] = 1'b1; // Transition to S1
                else next_state[0] = 1'b1; // Transition to S0
            end
            default: next_state = 10'b0000000000; // Default case to handle unexpected states
        endcase
    end

endmodule