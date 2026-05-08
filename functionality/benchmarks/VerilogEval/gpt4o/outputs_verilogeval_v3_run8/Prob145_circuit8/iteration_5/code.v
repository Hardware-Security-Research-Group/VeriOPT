module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

// Internal register for edge detection
reg a_prev;

// State encoding for FSM
typedef enum reg [1:0] {
    STATE_IDLE = 2'b00,     // Initial state
    STATE_P_ACTIVE = 2'b01, // State when `p` should be active
    STATE_Q_ACTIVE = 2'b10  // State when `q` should be active
} state_t;

// Current state register
state_t current_state;

// Initial reset logic
initial begin
    // Initialize state and outputs
    current_state = STATE_IDLE;
    p = 0;
    q = 0;
    a_prev = 0;
end

// State transition logic with edge detection
always @(posedge clock) begin
    // Update previous state of `a`
    a_prev <= a;
    
    case (current_state)
        STATE_IDLE: begin
            // Transition from IDLE to P_ACTIVE on rising edge of `a`
            if (a_prev == 0 && a == 1) begin
                current_state <= STATE_P_ACTIVE;
            end
        end
        STATE_P_ACTIVE: begin
            // Transition to Q_ACTIVE on falling edge of `a`
            if (a_prev == 1 && a == 0) begin
                current_state <= STATE_Q_ACTIVE;
            end
        end
        STATE_Q_ACTIVE: begin
            // Transition back to IDLE on rising edge of `a`
            if (a_prev == 0 && a == 1) begin
                current_state <= STATE_IDLE;
            end
        end
    endcase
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