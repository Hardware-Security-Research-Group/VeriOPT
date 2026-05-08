module fsm(
    input wire CLK,      // Clock signal
    input wire RST,      // Reset signal
    input wire IN,       // Input signal
    output reg MATCH     // Output signal indicating match
);

// State definitions using parameters
parameter IDLE   = 3'b000;
parameter S1     = 3'b001;
parameter S10    = 3'b010;
parameter S100   = 3'b011;
parameter S1001  = 3'b100;
parameter S10011 = 3'b101;

// Registers to hold the current and next states
reg [2:0] current_state, next_state;

// Step 3: State Register Logic
// On the positive edge of the clock or the negative edge of reset
always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        current_state <= IDLE; // Fix: Ensure FSM resets to IDLE
        MATCH <= 0;            // Fix: Reset MATCH to 0 on reset
    end else begin
        current_state <= next_state; // Update current state
    end
end

// Step 4: Next State Logic
// Determine the next state based on the current state and input
always @(*) begin
    case (current_state)
        IDLE: begin
            if (IN) next_state = S1; // Transition to S1 on input '1'
            else next_state = IDLE;  // Remain in IDLE
        end
        S1: begin
            if (!IN) next_state = S10; // Transition to S10 on input '0'
            else next_state = S1;      // Remain in S1
        end
        S10: begin
            if (!IN) next_state = S100; // Transition to S100 on input '0'
            else next_state = S1;       // Go back to S1 on input '1'
        end
        S100: begin
            if (IN) next_state = S1001; // Transition to S1001 on input '1'
            else next_state = IDLE;     // Go back to IDLE on input '0'
        end
        S1001: begin
            if (IN) next_state = S10011; // Transition to S10011 on input '1'
            else next_state = S10;       // Loop back to S10 on input '0'
        end
        S10011: begin
            next_state = S10; // Fix: Go back to S10 for continuous detection
        end
        default: begin
            next_state = IDLE; // Default to IDLE
        end
    endcase
end

// Step 5: Output Logic
// Set MATCH to 1 when in state S10011
always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        MATCH <= 0; // Fix: Ensure MATCH is reset to 0
    end else if (current_state == S10011) begin
        MATCH <= 1; // Set MATCH to 1 on reaching S10011
    end else begin
        MATCH <= 0; // Otherwise, set MATCH to 0
    end
end

endmodule