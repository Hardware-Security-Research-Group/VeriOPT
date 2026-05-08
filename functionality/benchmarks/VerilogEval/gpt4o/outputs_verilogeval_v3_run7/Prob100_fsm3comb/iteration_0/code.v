module TopModule (
    input wire in,              // Input signal
    input wire [1:0] state,     // Current state (2 bits)
    output reg [1:0] next_state,// Next state (2 bits)
    output reg out              // Output signal
);

// Step 2: Define Parameters for State Encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement Combinational Logic for State Transition
always @(*) begin
    case (state)
        A: begin
            // If current state is A
            if (in == 1'b0)
                next_state = A; // Transition to A if in=0
            else
                next_state = B; // Transition to B if in=1
        end
        B: begin
            // If current state is B
            if (in == 1'b0)
                next_state = C; // Transition to C if in=0
            else
                next_state = B; // Remain in B if in=1
        end
        C: begin
            // If current state is C
            if (in == 1'b0)
                next_state = A; // Transition to A if in=0
            else
                next_state = D; // Transition to D if in=1
        end
        D: begin
            // If current state is D
            if (in == 1'b0)
                next_state = C; // Transition to C if in=0
            else
                next_state = B; // Transition to B if in=1
        end
        default: next_state = A; // Default case (should not occur)
    endcase
end

// Step 4: Implement Combinational Logic for Output
always @(*) begin
    case (state)
        A, B, C: out = 1'b0; // Output is 0 for states A, B, C
        D: out = 1'b1;       // Output is 1 for state D
        default: out = 1'b0; // Default case (should not occur)
    endcase
end

endmodule