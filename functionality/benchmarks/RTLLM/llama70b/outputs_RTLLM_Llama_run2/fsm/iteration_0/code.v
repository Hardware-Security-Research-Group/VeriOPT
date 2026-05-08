// Define the fsm module
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 1: Define the FSM States
parameter S0 = 3'd0; // Initial state
parameter S1 = 3'd1; // State after receiving 1
parameter S2 = 3'd2; // State after receiving 0 after S1
parameter S3 = 3'd3; // State after receiving 0 after S2
parameter S4 = 3'd4; // State after receiving 1 after S3
parameter S5 = 3'd5; // State after receiving 1 after S4 (MATCH state)

reg [2:0] state; // Register to store the current state

// Step 2: Determine the State Transitions
always @(posedge CLK or posedge RST) begin
    // Step 5: Handle Reset Condition
    if (RST) begin
        state <= S0; // Reset the state to S0 when RST is active
        MATCH <= 1'd0; // Reset the MATCH output to 0 when RST is active
    end else begin
        case (state)
            S0: begin
                // S0 -> S1: IN = 1
                if (IN) begin
                    state <= S1; // Transition to S1 when IN is 1
                end else begin
                    state <= S0; // Stay in S0 when IN is 0
                end
            end
            S1: begin
                // S1 -> S2: IN = 0
                if (!IN) begin
                    state <= S2; // Transition to S2 when IN is 0
                end else begin
                    state <= S1; // Stay in S1 when IN is 1
                end
            end
            S2: begin
                // S2 -> S3: IN = 0
                if (!IN) begin
                    state <= S3; // Transition to S3 when IN is 0
                end else begin
                    state <= S0; // Reset to S0 when IN is 1
                end
            end
            S3: begin
                // S3 -> S4: IN = 1
                if (IN) begin
                    state <= S4; // Transition to S4 when IN is 1
                end else begin
                    state <= S0; // Reset to S0 when IN is 0
                end
            end
            S4: begin
                // S4 -> S5: IN = 1
                if (IN) begin
                    state <= S5; // Transition to S5 when IN is 1
                end else begin
                    state <= S0; // Reset to S0 when IN is 0
                end
            end
            S5: begin
                // S5 -> S0: IN = 0 (reset to initial state)
                if (!IN) begin
                    state <= S0; // Reset to S0 when IN is 0
                end else begin
                    state <= S5; // Stay in S5 when IN is 1
                end
            end
        endcase
    end
end

// Step 3: Define the Output Logic
always @(posedge CLK or posedge RST) begin
    // Step 5: Handle Reset Condition
    if (RST) begin
        MATCH <= 1'd0; // Reset the MATCH output to 0 when RST is active
    end else begin
        case (state)
            S5: begin
                // MATCH = 1 when in state S5
                MATCH <= 1'd1; // Set MATCH to 1 when in state S5
            end
            default: begin
                // MATCH = 0 otherwise
                MATCH <= 1'd0; // Set MATCH to 0 when not in state S5
            end
        endcase
    end
end

endmodule