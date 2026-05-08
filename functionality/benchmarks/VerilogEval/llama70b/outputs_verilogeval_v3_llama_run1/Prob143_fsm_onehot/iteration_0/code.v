// Step 1: Define the Module Interface
module TopModule(
    input in,
    input [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

// Step 2: Determine the Current State
// Since the state machine uses one-hot encoding, 
// we can directly use the state vector to determine the current state

// Step 3: Implement State Transition Logic
// We will use a case statement to handle each possible current state
always @(*) begin
    // Initialize next_state to all zeros
    next_state = 10'b0;
    
    // Step 4: Generate Next State Outputs
    // Determine the next state based on the current state and input in
    if (state[0]) begin // S0
        if (in) begin
            next_state[1] = 1'b1; // Transition to S1
        end else begin
            next_state[0] = 1'b1; // Stay in S0
        end
    end else if (state[1]) begin // S1
        if (in) begin
            next_state[2] = 1'b1; // Transition to S2
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[2]) begin // S2
        if (in) begin
            next_state[3] = 1'b1; // Transition to S3
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[3]) begin // S3
        if (in) begin
            next_state[4] = 1'b1; // Transition to S4
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[4]) begin // S4
        if (in) begin
            next_state[5] = 1'b1; // Transition to S5
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[5]) begin // S5
        if (in) begin
            next_state[6] = 1'b1; // Transition to S6
        end else begin
            next_state[8] = 1'b1; // Transition to S8
        end
    end else if (state[6]) begin // S6
        if (in) begin
            next_state[7] = 1'b1; // Transition to S7
        end else begin
            next_state[9] = 1'b1; // Transition to S9
        end
    end else if (state[7]) begin // S7
        if (in) begin
            next_state[7] = 1'b1; // Stay in S7
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[8]) begin // S8
        if (in) begin
            next_state[1] = 1'b1; // Transition to S1
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end else if (state[9]) begin // S9
        if (in) begin
            next_state[1] = 1'b1; // Transition to S1
        end else begin
            next_state[0] = 1'b1; // Transition to S0
        end
    end
    
    // Step 5: Implement Output Logic
    // Determine the output values based on the current state and input in
    if (state[7]) begin // S7
        out1 = 1'b0;
        out2 = 1'b1;
    end else if (state[8]) begin // S8
        out1 = 1'b1;
        out2 = 1'b0;
    end else if (state[9]) begin // S9
        out1 = 1'b1;
        out2 = 1'b1;
    end else begin
        out1 = 1'b0;
        out2 = 1'b0;
    end
end

endmodule