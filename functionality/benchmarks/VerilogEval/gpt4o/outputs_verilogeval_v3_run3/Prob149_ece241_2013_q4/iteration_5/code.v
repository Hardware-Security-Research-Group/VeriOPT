module TopModule (
    input clk,         // Clock input
    input reset,       // Active-high synchronous reset
    input [2:0] s,     // 3-bit input for sensor readings
    output reg fr2,    // Output for flow rate control
    output reg fr1,    // Output for flow rate control
    output reg fr0,    // Output for flow rate control
    output reg dfr     // Output for supplemental flow rate control
);

// Step 2: Define States for the Water Level
parameter STATE_ABOVE_S2     = 2'b00; // All sensors asserted
parameter STATE_BETWEEN_S2_S1 = 2'b01; // Sensors s[0] and s[1] asserted
parameter STATE_BETWEEN_S1_S0 = 2'b10; // Only sensor s[0] asserted
parameter STATE_BELOW_S0      = 2'b11; // No sensors asserted

// Step 3: Declare Registers for State Machine
reg [1:0] current_state;   // Register to hold the current state
reg [1:0] previous_state;  // Register to hold the previous state

// Step 4: Implement State Transition Logic with Correct Synchronous Reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: Correctly initialize the state and outputs during synchronous reset
        current_state <= STATE_BELOW_S0;
        previous_state <= STATE_BELOW_S0;
        fr2 <= 1;
        fr1 <= 1;
        fr0 <= 1;
        dfr <= 1;
    end else begin
        // Step 4.3: Transition between states based on sensor inputs
        case (s)
            3'b111: current_state <= STATE_ABOVE_S2;
            3'b011: current_state <= STATE_BETWEEN_S2_S1;
            3'b001: current_state <= STATE_BETWEEN_S1_S0;
            default: current_state <= STATE_BELOW_S0;
        endcase
    end
end

// Step 5: Output Logic Based on Current and Previous State
always @(posedge clk) begin
    if (!reset) begin
        case (current_state)
            STATE_ABOVE_S2: begin
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 0;
                dfr <= 0;
            end
            STATE_BETWEEN_S2_S1: begin
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 1;
                // Fix: Adjust logic for asserting dfr
                dfr <= (previous_state == STATE_BELOW_S0 || previous_state == STATE_BETWEEN_S1_S0);
            end
            STATE_BETWEEN_S1_S0: begin
                fr2 <= 0;
                fr1 <= 1;
                fr0 <= 1;
                // Fix: Adjust logic for asserting dfr
                dfr <= (previous_state == STATE_BELOW_S0 || previous_state == STATE_BELOW_S0);
            end
            STATE_BELOW_S0: begin
                fr2 <= 1;
                fr1 <= 1;
                fr0 <= 1;
                dfr <= 1; // All flow valves should be open
            end
        endcase

        // Step 6: Update Previous State
        previous_state <= current_state;
    end
end

endmodule