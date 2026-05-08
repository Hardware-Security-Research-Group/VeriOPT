module TopModule(
    input wire in,
    input wire [3:0] state,
    output reg [3:0] next_state,
    output reg out
);

// Step 2: Define State Encoding
// One-hot encoding for states
parameter A = 4'b0001;
parameter B = 4'b0010;
parameter C = 4'b0100;
parameter D = 4'b1000;

// Step 3: State Transition Logic
always @(*) begin
    case (state)
        // Sub-step for State A
        A: begin
            if (in == 0)
                next_state = A; // Next state is A
            else
                next_state = B; // Next state is B
        end

        // Sub-step for State B
        B: begin
            if (in == 0)
                next_state = C; // Next state is C
            else
                next_state = B; // Next state is B
        end

        // Sub-step for State C
        C: begin
            if (in == 0)
                next_state = A; // Next state is A
            else
                next_state = D; // Next state is D
        end

        // Sub-step for State D
        D: begin
            if (in == 0)
                next_state = C; // Next state is C
            else
                next_state = B; // Next state is B
        end

        // Default case to handle unexpected states
        default: begin
            next_state = A; // Default to initial state A
        end
    endcase
end

// Step 4: Output Logic
always @(*) begin
    case (state)
        A, B, C: out = 0; // Output is 0 for states A, B, C
        D: out = 1;       // Output is 1 for state D
        default: out = 0;  // Default output is 0
    endcase
end

endmodule