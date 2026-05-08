// Define the states of the FSM
// Define the states as parameters
parameter S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3, S4 = 3'd4, S5 = 3'd5;

module fsm(
    input CLK,
    input RST,
    input IN,
    output reg MATCH
);

reg [2:0] state; // 3 bits to represent 6 states

// Step 1: Initialize the state to S0
// Initialize the state to S0
initial state = S0;

always @(posedge CLK or posedge RST) begin
    // Step 6: Update the state on the positive edge of CLK or RST
    // Update the state on the positive edge of CLK or RST
    if (RST) begin
        // Step 7: Reset the state to S0 if RST is active
        // Reset the state to S0 if RST is active
        state <= S0; // Reset to S0
        MATCH <= 1'd0; // Reset MATCH to 0
    end
    else begin
        // Step 4: Implement the FSM using a case statement
        // Implement the FSM using a case statement
        case (state)
            S0: begin // S0: Initial state
                // State transition: S0 -> S1 if IN = 1
                // Fix: Correctly transition to S1 if IN = 1
                if (IN) begin
                    state <= S1; // Transition to S1
                    MATCH <= 1'd0; // MATCH is 0 in S1
                end
                else begin
                    state <= S0; // Stay in S0
                    MATCH <= 1'd0; // MATCH is 0 in S0
                end
            end
            S1: begin // S1: State after input 1
                // State transition: S1 -> S2 if IN = 0
                // Fix: Correctly transition to S2 if IN = 0
                if (~IN) begin
                    state <= S2; // Transition to S2
                    MATCH <= 1'd0; // MATCH is 0 in S2
                end
                else begin
                    state <= S1; // Stay in S1
                    MATCH <= 1'd0; // MATCH is 0 in S1
                end
            end
            S2: begin // S2: State after input 0
                // State transition: S2 -> S3 if IN = 0
                // Fix: Correctly transition to S3 if IN = 0
                if (~IN) begin
                    state <= S3; // Transition to S3
                    MATCH <= 1'd0; // MATCH is 0 in S3
                end
                else begin
                    state <= S1; // Back to S1
                    MATCH <= 1'd0; // MATCH is 0 in S1
                end
            end
            S3: begin // S3: State after input 0
                // State transition: S3 -> S4 if IN = 1
                // Fix: Correctly transition to S4 if IN = 1
                if (IN) begin
                    state <= S4; // Transition to S4
                    MATCH <= 1'd0; // MATCH is 0 in S4
                end
                else begin
                    state <= S0; // Back to S0
                    MATCH <= 1'd0; // MATCH is 0 in S0
                end
            end
            S4: begin // S4: State after input 1
                // State transition: S4 -> S5 if IN = 1
                // Fix: Correctly transition to S5 if IN = 1 and set MATCH to 1
                if (IN) begin
                    state <= S5; // Transition to S5
                    MATCH <= 1'd1; // MATCH is 1 in S5
                end
                else begin
                    state <= S0; // Back to S0
                    MATCH <= 1'd0; // MATCH is 0 in S0
                end
            end
            S5: begin // S5: State after input 1
                // State transition: S5 -> S0
                // Fix: Correctly transition to S0
                state <= S0; // Back to S0
                MATCH <= 1'd0; // MATCH is 0 in S0
            end
            default: begin
                // Default state transition: Reset to S0
                // Fix: Correctly reset to S0
                state <= S0; // Reset to S0
                MATCH <= 1'd0; // MATCH is 0 in S0
            end
        endcase
    end
end

endmodule