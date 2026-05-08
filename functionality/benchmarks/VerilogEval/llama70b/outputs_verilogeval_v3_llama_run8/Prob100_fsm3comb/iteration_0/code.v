// Step 1: Define the Module Interface
module TopModule(
    input in, 
    input [1:0] state, 
    output [1:0] next_state, 
    output out
);

// Step 2: Define the State Encoding
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Implement the State Transition Logic
always @(*) begin
    // Step 3: Determine the next state based on the current state and input
    case (state)
        A: begin // If current state is A
            if (!in) // If input is 0
                next_state = A; // Next state is A
            else // If input is 1
                next_state = B; // Next state is B
        end
        B: begin // If current state is B
            if (!in) // If input is 0
                next_state = C; // Next state is C
            else // If input is 1
                next_state = B; // Next state is B
        end
        C: begin // If current state is C
            if (!in) // If input is 0
                next_state = A; // Next state is A
            else // If input is 1
                next_state = D; // Next state is D
        end
        D: begin // If current state is D
            if (!in) // If input is 0
                next_state = C; // Next state is C
            else // If input is 1
                next_state = B; // Next state is B
        end
        default: next_state = A; // Default next state is A
    endcase
end

// Step 4: Implement the Output Logic
always @(*) begin
    // Step 4: Determine the output based on the current state
    case (state)
        A, B, C: out = 1'b0; // Output is 0 for states A, B, and C
        D: out = 1'b1; // Output is 1 for state D
        default: out = 1'b0; // Default output is 0
    endcase
end

endmodule