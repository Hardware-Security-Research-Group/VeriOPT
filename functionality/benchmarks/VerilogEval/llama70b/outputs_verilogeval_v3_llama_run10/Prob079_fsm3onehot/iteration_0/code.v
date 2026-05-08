// Step 1: Define the module and its ports
module TopModule(
    input in, 
    input [3:0] state, 
    output [3:0] next_state, 
    output out
);

// Step 2: Define the state encoding
// Using one-hot state encoding: A=4'b0001, B=4'b0010, C=4'b0100, D=4'b1000
parameter A = 4'b0001;
parameter B = 4'b0010;
parameter C = 4'b0100;
parameter D = 4'b1000;

// Step 3: Implement the state transition logic
// Derive state transition logic equations by inspection assuming a one-hot encoding
always @(*) begin
    // Step 3a: Determine the next state based on the current state and input
    case (state)
        A: begin
            // If in = 0, next state is A; if in = 1, next state is B
            if (!in) next_state = A;
            else next_state = B;
        end
        B: begin
            // If in = 0, next state is C; if in = 1, next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
        C: begin
            // If in = 0, next state is A; if in = 1, next state is D
            if (!in) next_state = A;
            else next_state = D;
        end
        D: begin
            // If in = 0, next state is C; if in = 1, next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
        default: next_state = A; // Default to state A
    endcase
end

// Step 4: Implement the output logic
// Derive output logic equations by inspection assuming a one-hot encoding
always @(*) begin
    // Step 4a: Determine the output based on the current state
    case (state)
        A: out = 0; // Output is 0 in state A
        B: out = 0; // Output is 0 in state B
        C: out = 0; // Output is 0 in state C
        D: out = 1; // Output is 1 in state D
        default: out = 0; // Default output is 0
    endcase
end

endmodule