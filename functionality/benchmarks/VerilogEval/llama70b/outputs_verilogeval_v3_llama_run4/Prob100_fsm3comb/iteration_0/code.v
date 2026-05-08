module TopModule(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
);

// Step 1: Define the module interface
// Module interface is already defined above

// Step 2: Define the state encoding
// Define the state encoding as follows:
// A = 2'b00
// B = 2'b01
// C = 2'b10
// D = 2'b11
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the state transition logic
// Use a case statement to determine the next state based on the current state and input in
always @(*) begin
    case (state)
        // For each state, use the state transition table to determine the next state for in = 0 and in = 1
        A: next_state = (in) ? B : A; // Step 3: Implement state transition for state A
        B: next_state = (in) ? B : C; // Step 3: Implement state transition for state B
        C: next_state = (in) ? D : A; // Step 3: Implement state transition for state C
        D: next_state = (in) ? B : C; // Step 3: Implement state transition for state D
        default: next_state = A; // Step 3: Default next state
    endcase
end

// Step 4: Implement the output logic
// Use a case statement to determine the output out based on the current state
always @(*) begin
    case (state)
        // For each state, use the state transition table to determine the output
        A: out = 0; // Step 4: Implement output logic for state A
        B: out = 0; // Step 4: Implement output logic for state B
        C: out = 0; // Step 4: Implement output logic for state C
        D: out = 1; // Step 4: Implement output logic for state D
        default: out = 0; // Step 4: Default output
    endcase
end

// Step 5: Combine the state transition logic and output logic
// Already combined in the above always blocks

// Step 6: Assign the next state and output
// Already assigned in the above always blocks

endmodule