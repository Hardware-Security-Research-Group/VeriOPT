module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// State encoding for FSM
typedef enum reg [1:0] {
    STATE_IDLE = 2'b00,     // Initial state
    STATE_P_ACTIVE = 2'b01, // State when `p` should be active
    STATE_Q_ACTIVE = 2'b10  // State when `q` should be active
} state_t;

// Current state and next state registers
state_t current_state, next_state;

// Initial reset logic
initial begin
    // Initialize state and outputs
    current_state = STATE_IDLE;
    p = 0;
    q = 0;
end

// State transition logic
always @(posedge clock) begin
    case (current_state)
        STATE_IDLE: begin
            // Transition from IDLE to P_ACTIVE when `a` is 1
            if (a == 1) begin
                next_state <= STATE_P_ACTIVE;
            end
        end
        STATE_P_ACTIVE: begin
            // Set `p` to active
            p <= 1;
            // Transition to Q_ACTIVE when `a` is 0
            if (a == 0) begin
                next_state <= STATE_Q_ACTIVE;
            end
        end
        STATE_Q_ACTIVE: begin
            // Set `q` to active
            q <= 1;
            // Transition back to IDLE when `a` is 1
            if (a == 1) begin
                next_state <= STATE_IDLE;
            end
        end
    endcase
    // Update the current state
    current_state <= next_state;
end

// Output logic based on current state
always @(posedge clock) begin
    case (current_state)
        STATE_IDLE: begin
            // Reset both outputs in IDLE state
            p <= 0;
            q <= 0;
        end
        STATE_P_ACTIVE: begin
            // Activate `p` and reset `q` in P_ACTIVE state
            p <= 1;
            q <= 0;
        end
        STATE_Q_ACTIVE: begin
            // Activate `q` and reset `p` in Q_ACTIVE state
            p <= 0;
            q <= 1;
        end
    endcase
end

endmodule