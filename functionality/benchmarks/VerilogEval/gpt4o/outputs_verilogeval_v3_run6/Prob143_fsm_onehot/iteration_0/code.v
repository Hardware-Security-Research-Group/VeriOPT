module TopModule(
    input in,
    input [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 2: Initialize the Output Signals
    always @(*) begin
        next_state = 10'b0; // Default value for next_state
        out1 = 0;           // Default value for out1
        out2 = 0;           // Default value for out2

        // Step 3: Implement State Transition Logic
        // Check each current state and determine the next state
        if (state[0]) begin // Current state is S0
            if (in) 
                next_state[1] = 1; // Transition to S1
            else 
                next_state[0] = 1; // Remain in S0
        end

        if (state[1]) begin // Current state is S1
            if (in) 
                next_state[2] = 1; // Transition to S2
            else 
                next_state[0] = 1; // Transition to S0
        end

        if (state[2]) begin // Current state is S2
            if (in) 
                next_state[3] = 1; // Transition to S3
            else 
                next_state[0] = 1; // Transition to S0
        end

        if (state[3]) begin // Current state is S3
            if (in) 
                next_state[4] = 1; // Transition to S4
            else 
                next_state[0] = 1; // Transition to S0
        end

        if (state[4]) begin // Current state is S4
            if (in) 
                next_state[5] = 1; // Transition to S5
            else 
                next_state[0] = 1; // Transition to S0
        end

        if (state[5]) begin // Current state is S5
            if (in) 
                next_state[6] = 1; // Transition to S6
            else 
                next_state[8] = 1; // Transition to S8
        end

        if (state[6]) begin // Current state is S6
            if (in) 
                next_state[7] = 1; // Transition to S7
            else 
                next_state[9] = 1; // Transition to S9
        end

        if (state[7]) begin // Current state is S7
            if (in) 
                next_state[7] = 1; // Remain in S7
            else 
                next_state[0] = 1; // Transition to S0
            // Step 4: Implement Output Logic
            out2 = 1; // Set out2 for S7
        end

        if (state[8]) begin // Current state is S8
            if (in) 
                next_state[1] = 1; // Transition to S1
            else 
                next_state[0] = 1; // Transition to S0
            // Implement Output Logic
            out1 = 1; // Set out1 for S8
        end

        if (state[9]) begin // Current state is S9
            if (in) 
                next_state[1] = 1; // Transition to S1
            else 
                next_state[0] = 1; // Transition to S0
            // Implement Output Logic
            out1 = 1; // Set out1 for S9
            out2 = 1; // Set out2 for S9
        end
    end
endmodule