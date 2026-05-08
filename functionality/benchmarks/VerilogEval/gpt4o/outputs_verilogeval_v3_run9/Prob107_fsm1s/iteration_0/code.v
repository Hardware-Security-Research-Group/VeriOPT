module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

// Parameters for state encoding
parameter STATE_B = 1'b0; // State B
parameter STATE_A = 1'b1; // State A

// Register to hold the current state
reg state;

// Combinational logic to determine the next state
reg next_state;
always @(*) begin
    case (state)
        STATE_B: begin
            if (in == 0)
                next_state = STATE_A; // Transition from B to A on in=0
            else
                next_state = STATE_B; // Stay in B on in=1
        end
        STATE_A: begin
            if (in == 0)
                next_state = STATE_B; // Transition from A to B on in=0
            else
                next_state = STATE_A; // Stay in A on in=1
        end
        default: next_state = STATE_B; // Default to state B for safety
    endcase
end

// Sequential logic for state transition
always @(posedge clk) begin
    if (reset)
        state <= STATE_B; // Synchronous reset to state B
    else
        state <= next_state; // Update state to next_state
end

// Output logic based on the current state
always @(*) begin
    case (state)
        STATE_B: out = 1'b1; // Output is 1 in state B
        STATE_A: out = 1'b0; // Output is 0 in state A
        default: out = 1'b1; // Default output to 1 for safety
    endcase
end

endmodule