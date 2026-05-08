module TopModule (
    input wire in,
    input wire [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 3: State Transition Logic
    always @(*) begin
        // Initialize next_state to zero
        next_state = 10'b0000000000;

        // Handle state transitions based on current state and input
        if (state[0]) begin  // S0
            if (in)
                next_state[1] = 1; // Transition to S1
            else
                next_state[0] = 1; // Stay in S0
        end
        if (state[1]) begin  // S1
            if (in)
                next_state[2] = 1; // Transition to S2
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[2]) begin  // S2
            if (in)
                next_state[3] = 1; // Transition to S3
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[3]) begin  // S3
            if (in)
                next_state[4] = 1; // Transition to S4
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[4]) begin  // S4
            if (in)
                next_state[5] = 1; // Transition to S5
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[5]) begin  // S5
            if (in)
                next_state[6] = 1; // Transition to S6
            else
                next_state[8] = 1; // Transition to S8
        end
        if (state[6]) begin  // S6
            if (in)
                next_state[7] = 1; // Transition to S7
            else
                next_state[9] = 1; // Transition to S9
        end
        if (state[7]) begin  // S7
            if (in)
                next_state[7] = 1; // Stay in S7
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[8]) begin  // S8
            if (in)
                next_state[1] = 1; // Transition to S1
            else
                next_state[0] = 1; // Transition to S0
        end
        if (state[9]) begin  // S9
            if (in)
                next_state[1] = 1; // Transition to S1
            else
                next_state[0] = 1; // Transition to S0
        end
    end

    // Step 4: Output Logic
    always @(*) begin
        // Default outputs
        out1 = 0;
        out2 = 0;

        // Set outputs based on current state
        if (state[7]) begin  // S7
            out2 = 1;
        end
        if (state[8]) begin  // S8
            out1 = 1;
        end
        if (state[9]) begin  // S9
            out1 = 1;
            out2 = 1;
        end
    end

endmodule