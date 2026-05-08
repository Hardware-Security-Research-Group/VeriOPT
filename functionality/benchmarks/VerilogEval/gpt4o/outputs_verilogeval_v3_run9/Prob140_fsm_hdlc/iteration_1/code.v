module TopModule (
    input clk,           // Clock signal
    input reset,         // Active high synchronous reset
    input in,            // Input bit stream
    output reg disc,     // Discard signal
    output reg flag,     // Flag signal
    output reg err       // Error signal
);

    // State encoding
    typedef enum reg [3:0] {
        IDLE    = 4'b0000, // Initial state
        ONE_1   = 4'b0001, // Detected 1 '1'
        TWO_1S  = 4'b0010, // Detected 2 consecutive '1's
        THREE_1S= 4'b0011, // Detected 3 consecutive '1's
        FOUR_1S = 4'b0100, // Detected 4 consecutive '1's
        FIVE_1S = 4'b0101, // Detected 5 consecutive '1's
        SIX_1S  = 4'b0110, // Detected 6 consecutive '1's (potential flag or discard)
        FLAG    = 4'b0111, // Detected flag sequence
        DISCARD = 4'b1000, // Detected discard sequence
        ERROR   = 4'b1001  // Error state (7 or more consecutive '1's)
    } state_t;

    state_t current_state, next_state;

    // Step 3: Sequential logic for state transitions
    always @(posedge clk) begin
        if (reset) begin
            current_state <= IDLE; // Step 4: Reset logic to initial state
        end else begin
            current_state <= next_state; // Update current state
        end
    end

    // Step 6: Next state logic
    always @(*) begin
        // Default next state is the current state
        next_state = current_state;
        // Default output values
        disc = 0;
        flag = 0;
        err = 0;

        case (current_state)
            IDLE: begin
                if (in) next_state = ONE_1; // Detected first '1'
            end
            ONE_1: begin
                if (in) next_state = TWO_1S; // Detected second '1'
                else next_state = IDLE; // Reset on '0'
            end
            TWO_1S: begin
                if (in) next_state = THREE_1S; // Detected third '1'
                else next_state = IDLE; // Reset on '0'
            end
            THREE_1S: begin
                if (in) next_state = FOUR_1S; // Detected fourth '1'
                else next_state = IDLE; // Reset on '0'
            end
            FOUR_1S: begin
                if (in) next_state = FIVE_1S; // Detected fifth '1'
                else next_state = IDLE; // Reset on '0'
            end
            FIVE_1S: begin
                if (in) next_state = SIX_1S; // Detected sixth '1'
                else next_state = IDLE; // Reset on '0'
            end
            SIX_1S: begin
                if (in) next_state = ERROR; // Detected seventh '1', error condition
                else next_state = DISCARD; // Detected 0 after 5 '1's
            end
            DISCARD: begin
                // Fix: Signal discard when 0111110 is detected
                disc = 1; 
                next_state = IDLE; // Return to IDLE after discard
            end
            ERROR: begin
                if (!in) next_state = IDLE; // Reset on '0'
                // Fix: Signal error when more than 6 consecutive '1's are detected
                err = 1; 
            end
            FLAG: begin
                // Fix: Signal flag for 01111110
                flag = 1; 
                next_state = IDLE; // Return to IDLE after flag
            end
        endcase
        
        // Fix: Check for flag sequence 01111110
        if (current_state == SIX_1S && in == 0) begin
            next_state = FLAG;
        end
    end

endmodule