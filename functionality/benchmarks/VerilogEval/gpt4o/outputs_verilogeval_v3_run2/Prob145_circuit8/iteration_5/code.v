module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Define additional states for managing transitions
    typedef enum reg [2:0] {
        IDLE,             // Initial state, waiting for a high signal on 'a'
        DETECT_RISING_A,  // State for detecting a rising edge on 'a'
        DETECT_FALLING_A, // State for detecting a falling edge on 'a'
        ACTIVATE_P,       // State for activating p
        ACTIVATE_Q        // State for activating q
    } state_t;
    
    state_t current_state, next_state;

    // Initialize states and outputs to ensure known start conditions
    initial begin
        p = 0;
        q = 0;
        current_state = IDLE;
        next_state = IDLE;
    end

    // State transition logic on the positive edge of the clock
    always @(posedge clock) begin
        current_state <= next_state;
    end

    // Next state logic and output logic based on current state and input
    always @(*) begin
        case (current_state)
            IDLE: begin
                p = 0;
                q = 0;
                if (a) begin
                    next_state = DETECT_RISING_A; // Transition on rising edge of 'a'
                end else begin
                    next_state = IDLE; // Remain in IDLE if 'a' is low
                end
            end
            DETECT_RISING_A: begin
                if (!a) begin
                    next_state = DETECT_FALLING_A; // Transition on falling edge of 'a'
                end else begin
                    next_state = DETECT_RISING_A; // Stay if 'a' remains high
                end
            end
            DETECT_FALLING_A: begin
                if (a) begin
                    next_state = ACTIVATE_P; // Transition to activate p
                end else begin
                    next_state = DETECT_FALLING_A; // Stay if 'a' remains low
                end
            end
            ACTIVATE_P: begin
                p = 1; // Set p to 1
                if (!a) begin
                    next_state = ACTIVATE_Q; // Transition to activate q
                end else begin
                    next_state = ACTIVATE_P; // Remain in ACTIVATE_P if 'a' is high
                end
            end
            ACTIVATE_Q: begin
                q = 1; // Set q to 1
                next_state = IDLE; // Return to IDLE after setting q
            end
            default: begin
                p = 0;
                q = 0;
                next_state = IDLE; // Default case to handle unexpected states
            end
        endcase
    end

endmodule