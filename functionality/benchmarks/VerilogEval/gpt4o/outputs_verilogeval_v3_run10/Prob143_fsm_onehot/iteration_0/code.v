module TopModule (
    input wire in,
    input wire [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

// Step 2: Initialize the state machine using one-hot encoding
// S0: state[0], S1: state[1], ..., S9: state[9]

// Step 3: State Transition Logic
always @(*) begin
    // Default next_state to zero
    next_state = 10'b0000000000;

    // Handle state transitions based on the current state and input
    case (1'b1) // Check which state is active
        state[0]: begin
            if (in == 0) next_state[0] = 1'b1; // S0 --0--> S0
            else if (in == 1) next_state[1] = 1'b1; // S0 --1--> S1
        end
        state[1]: begin
            if (in == 0) next_state[0] = 1'b1; // S1 --0--> S0
            else if (in == 1) next_state[2] = 1'b1; // S1 --1--> S2
        end
        state[2]: begin
            if (in == 0) next_state[0] = 1'b1; // S2 --0--> S0
            else if (in == 1) next_state[3] = 1'b1; // S2 --1--> S3
        end
        state[3]: begin
            if (in == 0) next_state[0] = 1'b1; // S3 --0--> S0
            else if (in == 1) next_state[4] = 1'b1; // S3 --1--> S4
        end
        state[4]: begin
            if (in == 0) next_state[0] = 1'b1; // S4 --0--> S0
            else if (in == 1) next_state[5] = 1'b1; // S4 --1--> S5
        end
        state[5]: begin
            if (in == 0) next_state[8] = 1'b1; // S5 --0--> S8
            else if (in == 1) next_state[6] = 1'b1; // S5 --1--> S6
        end
        state[6]: begin
            if (in == 0) next_state[9] = 1'b1; // S6 --0--> S9
            else if (in == 1) next_state[7] = 1'b1; // S6 --1--> S7
        end
        state[7]: begin
            if (in == 0) next_state[0] = 1'b1; // S7 --0--> S0
            else if (in == 1) next_state[7] = 1'b1; // S7 --1--> S7
        end
        state[8]: begin
            if (in == 0) next_state[0] = 1'b1; // S8 --0--> S0
            else if (in == 1) next_state[1] = 1'b1; // S8 --1--> S1
        end
        state[9]: begin
            if (in == 0) next_state[0] = 1'b1; // S9 --0--> S0
            else if (in == 1) next_state[1] = 1'b1; // S9 --1--> S1
        end
    endcase
end

// Step 4: Output Logic
always @(*) begin
    // Default outputs
    out1 = 1'b0;
    out2 = 1'b0;

    // Determine outputs based on the current state
    case (1'b1) // Check which state is active
        state[7]: out2 = 1'b1; // S7: out2 = 1
        state[8]: out1 = 1'b1; // S8: out1 = 1
        state[9]: begin
            out1 = 1'b1; // S9: out1 = 1
            out2 = 1'b1; // S9: out2 = 1
        end
    endcase
end

endmodule