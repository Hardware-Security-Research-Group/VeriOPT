module fsm (
    input CLK,        // Clock signal
    input RST,        // Reset signal
    input IN,         // Input signal
    output reg MATCH  // Output signal indicating match detection
);

    // Step 2: Define state encoding using local parameters
    typedef enum logic [2:0] {
        IDLE = 3'b000,      // Initial state
        S1 = 3'b001,        // Detected '1'
        S10 = 3'b010,       // Detected '10'
        S100 = 3'b011,      // Detected '100'
        S1001 = 3'b100,     // Detected '1001'
        MATCH_STATE = 3'b101 // Detected '10011'
    } state_type;

    // Register to hold the current state
    state_type state, next_state;

    // Step 3: State Transition Logic
    always @(posedge CLK or posedge RST) begin
        if (RST) begin
            // On reset, initialize state to IDLE and MATCH to 0
            state <= IDLE;
            MATCH <= 0;
        end else begin
            // Update state based on next_state
            state <= next_state;
        end
    end

    // Step 4: Next State Logic and Output Logic
    always @(*) begin
        next_state = state; // Default to hold the current state
        MATCH = 0;          // Default to no match

        case (state)
            IDLE: begin
                if (IN) 
                    next_state = S1; // Transition to S1 on input '1'
            end
            S1: begin
                if (~IN)
                    next_state = S10; // Transition to S10 on input '0'
                else
                    next_state = S1; // Stay in S1 if input is '1'
            end
            S10: begin
                if (~IN)
                    next_state = S100; // Transition to S100 on input '0'
                else
                    next_state = S1; // Reset to S1 if input is '1'
            end
            S100: begin
                if (IN)
                    next_state = S1001; // Transition to S1001 on input '1'
                else
                    next_state = S1; // Reset to S1 if input is '0'
            end
            S1001: begin
                if (IN) begin
                    next_state = MATCH_STATE; // Transition to MATCH_STATE on input '1'
                    MATCH = 1; // Set MATCH output to 1
                end else
                    next_state = S10; // Go to S10 if input is '0'
            end
            MATCH_STATE: begin
                if (IN)
                    next_state = S1; // Loop for continuous detection
                else
                    next_state = S10; // Prepare for potential continuous detection
            end
        endcase
    end

endmodule