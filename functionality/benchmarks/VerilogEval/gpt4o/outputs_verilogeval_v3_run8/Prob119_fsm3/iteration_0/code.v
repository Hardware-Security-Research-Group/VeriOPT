module TopModule (
    input  clk,       // Clock signal
    input  areset,    // Asynchronous reset signal
    input  in,        // Input signal
    output reg out    // Output signal
);

// Step 2: Define states using parameters
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

// Step 3: Declare the state register
reg [1:0] state, next_state;

// Step 4: State transition logic
always @(posedge clk or posedge areset) begin
    // 4a: Asynchronous reset logic
    if (areset)
        state <= A; // Reset to state A
    else
        state <= next_state; // Transition to the next state
end

// Next state logic based on current state and input
always @(*) begin
    case (state)
        A: begin
            if (in)
                next_state = B; // A to B on in=1
            else
                next_state = A; // Stay in A on in=0
        end
        B: begin
            if (in)
                next_state = B; // Stay in B on in=1
            else
                next_state = C; // B to C on in=0
        end
        C: begin
            if (in)
                next_state = D; // C to D on in=1
            else
                next_state = A; // C to A on in=0
        end
        D: begin
            if (in)
                next_state = B; // D to B on in=1
            else
                next_state = C; // D to C on in=0
        end
        default: next_state = A; // Default to state A
    endcase
end

// Step 5: Output logic
always @(*) begin
    case (state)
        D: out = 1; // Output is 1 in state D
        default: out = 0; // Output is 0 in states A, B, and C
    endcase
end

endmodule