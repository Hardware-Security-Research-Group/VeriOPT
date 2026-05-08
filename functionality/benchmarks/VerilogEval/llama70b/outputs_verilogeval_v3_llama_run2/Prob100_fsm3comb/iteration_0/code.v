module TopModule(
    input in,
    input [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

// Step 1: Declare the module
// The module TopModule is declared with the specified input and output ports

// Step 2: Define the state encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the state transition logic
// Use a case statement to handle each state (A, B, C, D)
// For each state, check the input in and determine the next state accordingly
always @(*) begin
    // Step 3: Implement the state transition logic
    case (state)
        A: begin
            // If the current state is A and in is 0, the next state is A
            // If the current state is A and in is 1, the next state is B
            if (!in) next_state = A;
            else next_state = B;
        end
        B: begin
            // If the current state is B and in is 0, the next state is C
            // If the current state is B and in is 1, the next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
        C: begin
            // If the current state is C and in is 0, the next state is A
            // If the current state is C and in is 1, the next state is D
            if (!in) next_state = A;
            else next_state = D;
        end
        D: begin
            // If the current state is D and in is 0, the next state is C
            // If the current state is D and in is 1, the next state is B
            if (!in) next_state = C;
            else next_state = B;
        end
    endcase
end

// Step 4: Implement the output logic
// Use a case statement to handle each state (A, B, C, D)
// For each state, determine the output out accordingly
always @(*) begin
    // Step 4: Implement the output logic
    case (state)
        A: begin
            // If the current state is A, the output is 0
            out = 0;
        end
        B: begin
            // If the current state is B, the output is 0
            out = 0;
        end
        C: begin
            // If the current state is C, the output is 0
            out = 0;
        end
        D: begin
            // If the current state is D, the output is 1
            out = 1;
        end
    endcase
end

// Step 5: Combine the state transition and output logic
// Combine the state transition and output logic into a single always block
// This step is already accomplished in the above code

// Step 6: Assign the next state and output
// The next state and output are already assigned in the above code

endmodule