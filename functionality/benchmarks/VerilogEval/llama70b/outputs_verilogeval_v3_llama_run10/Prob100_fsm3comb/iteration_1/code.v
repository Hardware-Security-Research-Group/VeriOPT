module TopModule(
    input in, // Input port
    input [1:0] state, // Input port for current state
    output logic [1:0] next_state, // Output port for next state, declared as logic
    output logic out // Output port, declared as logic
);

// Step 1: Define the Module Interface
// Module name is TopModule, input ports: in (1 bit) and state (2 bits), output ports: next_state (2 bits) and out (1 bit)

// Step 2: Define the State Encoding
// A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11
parameter A = 2'b00; // Parameter for state A
parameter B = 2'b01; // Parameter for state B
parameter C = 2'b10; // Parameter for state C
parameter D = 2'b11; // Parameter for state D

// Step 3: Implement the State Transition Logic
// Use a case statement to determine the next state based on the current state and input
always @(*) begin // Sensitivity list for always block
    // Step 3.1: Implement State A Logic
    // If the current state is A and in = 0, assign next_state = A
    // If the current state is A and in = 1, assign next_state = B
    // Output (out) for state A is 0
    if (state == A) begin // Check if current state is A
        if (!in) next_state = A; // If in is 0, assign next state as A
        else next_state = B; // If in is 1, assign next state as B
        out = 0; // Output for state A is 0
    end
    // Step 3.2: Implement State B Logic
    // If the current state is B and in = 0, assign next_state = C
    // If the current state is B and in = 1, assign next_state = B
    // Output (out) for state B is 0
    else if (state == B) begin // Check if current state is B
        if (!in) next_state = C; // If in is 0, assign next state as C
        else next_state = B; // If in is 1, assign next state as B
        out = 0; // Output for state B is 0
    end
    // Step 3.3: Implement State C Logic
    // If the current state is C and in = 0, assign next_state = A
    // If the current state is C and in = 1, assign next_state = D
    // Output (out) for state C is 0
    else if (state == C) begin // Check if current state is C
        if (!in) next_state = A; // If in is 0, assign next state as A
        else next_state = D; // If in is 1, assign next state as D
        out = 0; // Output for state C is 0
    end
    // Step 3.4: Implement State D Logic
    // If the current state is D and in = 0, assign next_state = C
    // If the current state is D and in = 1, assign next_state = B
    // Output (out) for state D is 1
    else if (state == D) begin // Check if current state is D
        if (!in) next_state = C; // If in is 0, assign next state as C
        else next_state = B; // If in is 1, assign next state as B
        out = 1; // Output for state D is 1
    end
end

// Fix suggested by evaluator: 
// Declare next_state and out as logic instead of reg
// This allows them to be used as output ports and l-values in the always block

endmodule