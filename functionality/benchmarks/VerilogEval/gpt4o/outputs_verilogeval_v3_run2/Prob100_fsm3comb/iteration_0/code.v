module TopModule(
    input in,
    input [1:0] state,
    output reg [1:0] next_state,
    output reg out
);

// Step 2: State Encoding
// Define parameters for the state encoding
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Combinational Logic for Next State
// Implement the logic to determine the next state based on current state and input
always @(*) begin
    case (state)
        A: begin
            if (in == 1'b0)
                next_state = A; // Transition from A to A on in=0
            else
                next_state = B; // Transition from A to B on in=1
        end
        B: begin
            if (in == 1'b0)
                next_state = C; // Transition from B to C on in=0
            else
                next_state = B; // Transition from B to B on in=1
        end
        C: begin
            if (in == 1'b0)
                next_state = A; // Transition from C to A on in=0
            else
                next_state = D; // Transition from C to D on in=1
        end
        D: begin
            if (in == 1'b0)
                next_state = C; // Transition from D to C on in=0
            else
                next_state = B; // Transition from D to B on in=1
        end
        default: next_state = A; // Default state
    endcase
end

// Step 4: Combinational Logic for Output
// Implement the logic to determine the output based on the current state
always @(*) begin
    case (state)
        A: out = 1'b0; // Output is 0 in state A
        B: out = 1'b0; // Output is 0 in state B
        C: out = 1'b0; // Output is 0 in state C
        D: out = 1'b1; // Output is 1 in state D
        default: out = 1'b0; // Default output
    endcase
end

endmodule