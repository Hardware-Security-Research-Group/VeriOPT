module TopModule(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
);

// Step 1: Define the Module Interface
// Module name is TopModule, input ports: in (1 bit) and state (2 bits), output ports: next_state (2 bits) and out (1 bit)

// Step 2: Define the State Encoding
// A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the State Transition Logic
// Use a case statement to determine the next state based on the current state and input
always @(*) begin
    // Step 3.1: Implement State A Logic
    // If the current state is A and in = 0, assign next_state = A
    // If the current state is A and in = 1, assign next_state = B
    // Output (out) for state A is 0
    if (state == A) begin
        if (!in) next_state = A;
        else next_state = B;
        out = 0;
    end
    // Step 3.2: Implement State B Logic
    // If the current state is B and in = 0, assign next_state = C
    // If the current state is B and in = 1, assign next_state = B
    // Output (out) for state B is 0
    else if (state == B) begin
        if (!in) next_state = C;
        else next_state = B;
        out = 0;
    end
    // Step 3.3: Implement State C Logic
    // If the current state is C and in = 0, assign next_state = A
    // If the current state is C and in = 1, assign next_state = D
    // Output (out) for state C is 0
    else if (state == C) begin
        if (!in) next_state = A;
        else next_state = D;
        out = 0;
    end
    // Step 3.4: Implement State D Logic
    // If the current state is D and in = 0, assign next_state = C
    // If the current state is D and in = 1, assign next_state = B
    // Output (out) for state D is 1
    else if (state == D) begin
        if (!in) next_state = C;
        else next_state = B;
        out = 1;
    end
end

endmodule