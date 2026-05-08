module TopModule(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
);

// Step 1: Define the module interface
// Module name is TopModule, inputs are in and state, outputs are next_state and out

// Step 2: Define the state encoding
// State encoding: A=2'b00, B=2'b01, C=2'b10, D=2'b11
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the state transition logic
// Use a case statement to determine the next state based on the current state and input in
always @(*) begin
    // Step 3a: Determine the next state for each state
    case (state)
        A: begin
            // Next state for A: A if in=0, B if in=1
            if (!in)
                next_state = A;
            else
                next_state = B;
        end
        B: begin
            // Next state for B: C if in=0, B if in=1
            if (!in)
                next_state = C;
            else
                next_state = B;
        end
        C: begin
            // Next state for C: A if in=0, D if in=1
            if (!in)
                next_state = A;
            else
                next_state = D;
        end
        D: begin
            // Next state for D: C if in=0, B if in=1
            if (!in)
                next_state = C;
            else
                next_state = B;
        end
    endcase
end

// Step 4: Implement the output logic
// Use a case statement to determine the output out based on the current state
always @(*) begin
    // Step 4a: Determine the output for each state
    case (state)
        A: begin
            // Output for A: 0
            out = 1'b0;
        end
        B: begin
            // Output for B: 0
            out = 1'b0;
        end
        C: begin
            // Output for C: 0
            out = 1'b0;
        end
        D: begin
            // Output for D: 1
            out = 1'b1;
        end
    endcase
end

// Step 5: Combine the state transition and output logic
// The state transition and output logic are combined in the above always blocks

endmodule