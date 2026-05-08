module fsm(
    input wire CLK,     // Clock signal
    input wire RST,     // Reset signal
    input wire IN,      // Input signal
    output reg MATCH    // Output signal indicating a match
);

    // State encoding
    parameter IDLE = 3'b000,
              S1 = 3'b001,
              S2 = 3'b010,
              S3 = 3'b011,
              S4 = 3'b100,
              MATCH_STATE = 3'b101;

    // Registers to hold the current state and the next state
    reg [2:0] state, next_state;

    // Step 3: State Transition Logic
    // This always block describes the logic for transitioning between states
    always @(*) begin
        case (state)
            // From IDLE, transition to S1 if IN is 1
            IDLE: next_state = (IN) ? S1 : IDLE;
            // From S1, transition to S2 if IN is 0
            S1: next_state = (~IN) ? S2 : S1;
            // From S2, transition to S3 if IN is 0
            S2: next_state = (~IN) ? S3 : IDLE;
            // From S3, transition to S4 if IN is 1
            S3: next_state = (IN) ? S4 : IDLE;
            // From S4, transition to MATCH_STATE if IN is 1
            S4: next_state = (IN) ? MATCH_STATE : IDLE;
            // From MATCH_STATE, transition to S1 if IN is 1, else S2
            MATCH_STATE: next_state = (IN) ? S1 : S2; // Fix applied here for overlapping sequences
            // Default case for safety
            default: next_state = IDLE;
        endcase
    end

    // Step 4: Output Logic
    // This always block determines the output MATCH based on the current state
    always @(*) begin
        // Assert MATCH when in MATCH_STATE
        MATCH = (state == MATCH_STATE); // Fix applied here to assert MATCH in the correct state
    end

    // Step 5: Sequential Logic
    // This always block updates the current state on the positive edge of CLK
    // or resets the state on the negative edge of RST
    always @(posedge CLK or negedge RST) begin
        if (!RST) begin
            // Step 6: Reset Logic
            // When RST is active, reset state to IDLE and MATCH to 0
            state <= IDLE;
            MATCH <= 0;
        end else begin
            // Update state to the next state
            state <= next_state;
        end
    end

endmodule