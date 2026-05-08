// Define the fsm module
module fsm(
    input IN,
    input CLK,
    input RST,
    output reg MATCH
);

// Step 1: Define the FSM States
// Fix: Use more descriptive naming convention for the states
parameter S_IDLE = 3'd0; // Initial state
parameter S_START = 3'd1; // State after receiving 1
parameter S_DATA0 = 3'd2; // State after receiving 0 after S_START
parameter S_DATA1 = 3'd3; // State after receiving 0 after S_DATA0
parameter S_MATCH0 = 3'd4; // State after receiving 1 after S_DATA1
parameter S_MATCH = 3'd5; // State after receiving 1 after S_MATCH0 (MATCH state)

reg [2:0] state; // Register to store the current state

// Step 2: Determine the State Transitions
// Fix: Re-examine the state transitions to ensure correct sequence handling
always @(posedge CLK or posedge RST) begin
    // Step 5: Handle Reset Condition
    if (RST) begin
        // Fix: Reset the state to S_IDLE and MATCH to 0 when RST is active
        state <= S_IDLE; 
        MATCH <= 1'd0; 
    end else begin
        case (state)
            S_IDLE: begin
                // S_IDLE -> S_START: IN = 1
                if (IN) begin
                    // Fix: Transition to S_START when IN is 1
                    state <= S_START; 
                end else begin
                    // Fix: Stay in S_IDLE when IN is 0
                    state <= S_IDLE; 
                end
            end
            S_START: begin
                // S_START -> S_DATA0: IN = 0
                if (!IN) begin
                    // Fix: Transition to S_DATA0 when IN is 0
                    state <= S_DATA0; 
                end else begin
                    // Fix: Stay in S_START when IN is 1
                    state <= S_START; 
                end
            end
            S_DATA0: begin
                // S_DATA0 -> S_DATA1: IN = 0
                if (!IN) begin
                    // Fix: Transition to S_DATA1 when IN is 0
                    state <= S_DATA1; 
                end else begin
                    // Fix: Reset to S_IDLE when IN is 1
                    state <= S_IDLE; 
                end
            end
            S_DATA1: begin
                // S_DATA1 -> S_MATCH0: IN = 1
                if (IN) begin
                    // Fix: Transition to S_MATCH0 when IN is 1
                    state <= S_MATCH0; 
                end else begin
                    // Fix: Reset to S_IDLE when IN is 0
                    state <= S_IDLE; 
                end
            end
            S_MATCH0: begin
                // S_MATCH0 -> S_MATCH: IN = 1
                if (IN) begin
                    // Fix: Transition to S_MATCH when IN is 1
                    state <= S_MATCH; 
                end else begin
                    // Fix: Reset to S_IDLE when IN is 0
                    state <= S_IDLE; 
                end
            end
            S_MATCH: begin
                // S_MATCH -> S_IDLE: IN = 0 (reset to initial state)
                if (!IN) begin
                    // Fix: Reset to S_IDLE when IN is 0
                    state <= S_IDLE; 
                end else begin
                    // Fix: Stay in S_MATCH when IN is 1
                    state <= S_MATCH; 
                end
            end
        endcase
    end
end

// Step 3: Define the Output Logic
// Fix: Re-examine the output logic to ensure correct MATCH signal handling
always @(posedge CLK or posedge RST) begin
    // Step 5: Handle Reset Condition
    if (RST) begin
        // Fix: Reset MATCH to 0 when RST is active
        MATCH <= 1'd0; 
    end else begin
        case (state)
            S_MATCH: begin
                // Fix: Set MATCH to 1 when in state S_MATCH
                MATCH <= 1'd1; 
            end
            default: begin
                // Fix: Set MATCH to 0 when not in state S_MATCH
                MATCH <= 1'd0; 
            end
        endcase
    end
end

endmodule