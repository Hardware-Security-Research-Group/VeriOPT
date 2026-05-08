module TopModule(
    input clock,
    input a,
    output reg p,
    output reg q
);

// Define states for the state machine
typedef enum logic [1:0] {
    S0, // Initial State
    S1, // State when `a` is detected high
    S2  // State when `p` should be set
} state_t;

// State registers
state_t current_state, next_state;

// Sequential logic for state transitions
always @(posedge clock) begin
    current_state <= next_state;
end

// Combinational logic for next state and output logic
always @(*) begin
    // Default assignments
    p = 1'b0;
    q = 1'b0;
    
    case (current_state)
        S0: begin
            if (a) begin
                next_state = S1; // Transition to S1 if `a` is high
            end else begin
                next_state = S0; // Remain in S0 if `a` is low
            end
        end
        S1: begin
            p = 1'b1; // Set `p` to 1 in state S1
            if (~a) begin
                next_state = S2; // Transition to S2 if `a` is low
            end else begin
                next_state = S1; // Remain in S1 if `a` is high
            end
        end
        S2: begin
            q = 1'b1; // Set `q` to 1 in state S2
            next_state = S0; // Transition back to S0
        end
        default: begin
            next_state = S0; // Default to S0 for safety
        end
    endcase
end

endmodule