// Step 1: Define the module and ports
module TopModule(
    input in,
    input [9:0] state,
    output reg [9:0] next_state, // Fix: Changed from wire to reg
    output reg out1, // Fix: Changed from wire to reg
    output reg out2 // Fix: Changed from wire to reg
);

// Step 2: Determine the current state
// Since the state machine uses one-hot encoding, we can directly use the state bits
// to determine the current state

// Step 3: Implement the state transition logic
// We will use a case statement to handle each possible current state
always @(*) begin
    // Initialize next_state to 0
    next_state = 10'b0;
    
    // Check which state is currently active
    if (state[0]) begin // S0
        // S0 (0, 0) --0--> S0
        // S0 (0, 0) --1--> S1
        if (!in) next_state[0] = 1'b1; // Stay in S0
        else next_state[1] = 1'b1; // Go to S1
    end else if (state[1]) begin // S1
        // S1 (0, 0) --0--> S0
        // S1 (0, 0) --1--> S2
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[2] = 1'b1; // Go to S2
    end else if (state[2]) begin // S2
        // S2 (0, 0) --0--> S0
        // S2 (0, 0) --1--> S3
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[3] = 1'b1; // Go to S3
    end else if (state[3]) begin // S3
        // S3 (0, 0) --0--> S0
        // S3 (0, 0) --1--> S4
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[4] = 1'b1; // Go to S4
    end else if (state[4]) begin // S4
        // S4 (0, 0) --0--> S0
        // S4 (0, 0) --1--> S5
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[5] = 1'b1; // Go to S5
    end else if (state[5]) begin // S5
        // S5 (0, 0) --0--> S8
        // S5 (0, 0) --1--> S6
        if (!in) next_state[8] = 1'b1; // Go to S8
        else next_state[6] = 1'b1; // Go to S6
    end else if (state[6]) begin // S6
        // S6 (0, 0) --0--> S9
        // S6 (0, 0) --1--> S7
        if (!in) next_state[9] = 1'b1; // Go to S9
        else next_state[7] = 1'b1; // Go to S7
    end else if (state[7]) begin // S7
        // S7 (0, 1) --0--> S0
        // S7 (0, 1) --1--> S7
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[7] = 1'b1; // Stay in S7
    end else if (state[8]) begin // S8
        // S8 (1, 0) --0--> S0
        // S8 (1, 0) --1--> S1
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[1] = 1'b1; // Go to S1
    end else if (state[9]) begin // S9
        // S9 (1, 1) --0--> S0
        // S9 (1, 1) --1--> S1
        if (!in) next_state[0] = 1'b1; // Go to S0
        else next_state[1] = 1'b1; // Go to S1
    end
end

// Step 4: Implement the output logic
// We will use a case statement to handle each possible current state
always @(*) begin
    // Initialize out1 and out2 to 0
    out1 = 1'b0; // Fix: Using reg out1 to assign value
    out2 = 1'b0; // Fix: Using reg out2 to assign value
    
    // Check which state is currently active
    if (state[7]) begin // S7
        // S7 (0, 1)
        out2 = 1'b1; // Fix: Using reg out2 to assign value
    end else if (state[8]) begin // S8
        // S8 (1, 0)
        out1 = 1'b1; // Fix: Using reg out1 to assign value
    end else if (state[9]) begin // S9
        // S9 (1, 1)
        out1 = 1'b1; // Fix: Using reg out1 to assign value
        out2 = 1'b1; // Fix: Using reg out2 to assign value
    end
end

// Step 5: Handle combinational states
// We don't need to do anything here, as the case statement in Step 3 and Step 4
// will handle the combinational states correctly

// Step 6: Assign next_state and output values
// This is already done in the case statements above

// Step 7: Test and verify the implementation
// This will be done later using a testbench
endmodule