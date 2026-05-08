module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Define states for state machine
    typedef enum reg [1:0] {
        STATE_IDLE = 2'b00,
        STATE_PULSE = 2'b01,
        STATE_HOLD = 2'b10
    } state_t;

    state_t current_state, next_state;

    // Initial block to set the initial values of outputs and state
    initial begin
        p = 0;
        q = 0;
        current_state = STATE_IDLE;
    end

    // Always block for state transitions and output logic
    always @(posedge clock or negedge clock) begin
        case (current_state)
            STATE_IDLE: begin
                // Transition to STATE_PULSE on rising edge if `a` is 1
                if (clock && a) begin
                    p <= 1; // Set `p` on rising edge when `a` is 1
                    next_state <= STATE_PULSE;
                end else begin
                    p <= 0;
                    next_state <= STATE_IDLE;
                end
            end

            STATE_PULSE: begin
                // Set `q` on falling edge
                if (!clock) begin
                    q <= 1;
                    next_state <= STATE_HOLD;
                end
            end

            STATE_HOLD: begin
                // Reset both `p` and `q` on falling edge if `a` is 1
                if (!clock && a) begin
                    p <= 0;
                    q <= 0;
                    next_state <= STATE_IDLE;
                end else if (!clock && !a) begin
                    next_state <= STATE_IDLE;
                end
            end
        endcase

        // Update the current state to the next state
        current_state <= next_state;
    end

endmodule