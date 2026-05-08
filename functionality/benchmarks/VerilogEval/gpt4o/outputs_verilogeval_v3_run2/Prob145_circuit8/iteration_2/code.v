module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Define states using an enumerated type for clarity
    typedef enum reg [1:0] {
        IDLE,   // State where p and q are both 0
        SET_P,  // State where p is set to 1
        SET_Q   // State where q is set to 1
    } state_t;
    
    state_t current_state, next_state;

    // Initialize states and outputs to avoid undefined states
    initial begin
        p = 0;
        q = 0;
        current_state = IDLE;
        next_state = IDLE;
    end

    // Step: State transition logic on the positive edge of the clock
    always @(posedge clock) begin
        current_state <= next_state;
    end

    // Step: Next state logic and output logic based on current state and input
    always @(*) begin
        case (current_state)
            IDLE: begin
                // In IDLE state, both p and q are 0
                p = 0;
                q = 0;
                if (a) begin
                    // Transition to SET_P state if input a is 1
                    next_state = SET_P;
                end else begin
                    // Remain in IDLE state if input a is 0
                    next_state = IDLE;
                end
            end
            SET_P: begin
                // In SET_P state, p is set to 1
                p = 1;
                q = 0;
                if (!a) begin
                    // Transition to SET_Q state if input a is 0
                    next_state = SET_Q;
                end else begin
                    // Remain in SET_P state if input a is 1
                    next_state = SET_P;
                end
            end
            SET_Q: begin
                // In SET_Q state, q is set to 1
                p = 0;
                q = 1;
                if (a) begin
                    // Transition back to IDLE state if input a is 1
                    next_state = IDLE;
                end else begin
                    // Remain in SET_Q state if input a is 0
                    next_state = SET_Q;
                end
            end
            default: begin
                // Default case to handle unexpected states
                p = 0;
                q = 0;
                next_state = IDLE;
            end
        endcase
    end

endmodule