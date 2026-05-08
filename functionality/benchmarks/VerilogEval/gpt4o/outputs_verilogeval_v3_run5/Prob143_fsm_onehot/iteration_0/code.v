module TopModule (
    input wire in,           // Input signal
    input wire [9:0] state,  // Current state (one-hot encoded)
    output reg [9:0] next_state, // Next state (one-hot encoded)
    output reg out1,         // Output 1
    output reg out2          // Output 2
);

    // Step 2: Initialize Output Ports
    initial begin
        next_state = 10'b0000000000; // Initialize next_state to zero
        out1 = 0;                    // Initialize out1 to zero
        out2 = 0;                    // Initialize out2 to zero
    end

    // Step 3: Implement State Transition Logic
    always @(*) begin
        // Reset next_state to zero initially in each cycle
        next_state = 10'b0000000000;
        out1 = 0; // Default output assignments
        out2 = 0;

        // Step 4: Handle State Transitions with One-Hot Encoding
        case (state)
            10'b0000000001: begin // S0
                if (in) next_state[1] = 1; // Transition to S1
                else next_state[0] = 1;    // Stay in S0
            end
            10'b0000000010: begin // S1
                if (in) next_state[2] = 1; // Transition to S2
                else next_state[0] = 1;    // Transition to S0
            end
            10'b0000000100: begin // S2
                if (in) next_state[3] = 1; // Transition to S3
                else next_state[0] = 1;    // Transition to S0
            end
            10'b0000001000: begin // S3
                if (in) next_state[4] = 1; // Transition to S4
                else next_state[0] = 1;    // Transition to S0
            end
            10'b0000010000: begin // S4
                if (in) next_state[5] = 1; // Transition to S5
                else next_state[0] = 1;    // Transition to S0
            end
            10'b0000100000: begin // S5
                if (in) next_state[6] = 1; // Transition to S6
                else next_state[8] = 1;    // Transition to S8
            end
            10'b0001000000: begin // S6
                if (in) next_state[7] = 1; // Transition to S7
                else next_state[9] = 1;    // Transition to S9
            end
            10'b0010000000: begin // S7
                out2 = 1;                // Output (0, 1)
                if (in) next_state[7] = 1; // Stay in S7
                else next_state[0] = 1;    // Transition to S0
            end
            10'b0100000000: begin // S8
                out1 = 1;                // Output (1, 0)
                if (in) next_state[1] = 1; // Transition to S1
                else next_state[0] = 1;    // Transition to S0
            end
            10'b1000000000: begin // S9
                out1 = 1;                // Output (1, 1)
                out2 = 1;
                if (in) next_state[1] = 1; // Transition to S1
                else next_state[0] = 1;    // Transition to S0
            end
            default: begin
                next_state = 10'b0000000000; // Reset to S0 on invalid state
            end
        endcase
    end

endmodule