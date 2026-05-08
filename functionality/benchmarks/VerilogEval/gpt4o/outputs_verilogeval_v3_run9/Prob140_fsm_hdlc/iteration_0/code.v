module TopModule (
    input clk,           // Clock signal
    input reset,         // Active high synchronous reset
    input in,            // Input bit stream
    output reg disc,     // Discard signal
    output reg flag,     // Flag signal
    output reg err       // Error signal
);

    // State encoding
    typedef enum reg [2:0] {
        IDLE    = 3'b000, // Initial state
        ONE_1   = 3'b001, // Detected 1 '1'
        TWO_1S  = 3'b010, // Detected 2 consecutive '1's
        THREE_1S= 3'b011, // Detected 3 consecutive '1's
        FOUR_1S = 3'b100, // Detected 4 consecutive '1's
        FIVE_1S = 3'b101, // Detected 5 consecutive '1's
        SIX_1S  = 3'b110, // Detected 6 consecutive '1's (potential flag or discard)
        ERROR   = 3'b111  // Error state (7 or more consecutive '1's)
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
                else begin
                    next_state = IDLE; // Detected 0 after 5 '1's
                    disc = 1; // Step 6: Signal discard
                end
            end
            ERROR: begin
                if (!in) next_state = IDLE; // Reset on '0'
                err = 1; // Step 6: Signal error
            end
        endcase
        
        // Step 7: Set flag for 01111110 pattern
        if (current_state == SIX_1S && in == 0) begin
            flag = 1; // Signal flag for 01111110
        end
    end

endmodule