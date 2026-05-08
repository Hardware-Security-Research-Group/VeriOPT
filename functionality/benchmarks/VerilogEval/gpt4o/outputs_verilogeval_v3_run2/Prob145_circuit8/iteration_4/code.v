module TopModule (
    input clock,
    input a,
    output reg p,
    output reg q
);

    // Define more granular states for better control over transitions
    typedef enum reg [2:0] {
        IDLE,           // Initial state, both p and q are 0
        DETECT_A_HIGH,  // State for detecting a high transition in 'a'
        DETECT_A_LOW,   // State for detecting a low transition in 'a'
        SET_P,          // State where p is set to 1
        SET_Q           // State where q is set to 1
    } state_t;
    
    state_t current_state, next_state;

    // Initialize states and outputs to prevent undefined behavior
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
                    next_state = DETECT_A_HIGH; // Transition to detect a high
                end else begin
                    next_state = IDLE; // Remain in IDLE if 'a' is low
                end
            end
            DETECT_A_HIGH: begin
                if (!a) begin
                    next_state = DETECT_A_LOW; // Transition to detect a low
                end else begin
                    next_state = DETECT_A_HIGH; // Stay if 'a' remains high
                end
            end
            DETECT_A_LOW: begin
                if (a) begin
                    next_state = SET_P; // Set p when 'a' goes high again
                end else begin
                    next_state = DETECT_A_LOW; // Stay if 'a' remains low
                end
            end
            SET_P: begin
                p = 1; // Set p to 1
                if (!a) begin
                    next_state = SET_Q; // Transition to set q
                end else begin
                    next_state = SET_P; // Remain in SET_P if 'a' is high
                end
            end
            SET_Q: begin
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