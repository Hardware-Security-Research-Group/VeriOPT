// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  reset,
    input  [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// Step 2: Determine the State Machine Logic
// Define the states
reg [1:0] state; // 0: STATE_LOW, 1: STATE_MID, 2: STATE_HIGH
reg [1:0] prev_state; // previous state

// Step 3: Implement the State Machine
always @(posedge clk) begin
    // Fix the reset logic: only check for reset during the positive edge of the clock
    if (reset) begin
        // Step 5: Implement the Reset Logic
        state <= 2'b00; // reset to STATE_LOW
        prev_state <= 2'b00;
        fr2 <= 1'b1;
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
    end else begin
        // Update previous state
        prev_state <= state;
        
        // Update state based on sensor inputs
        // Step 2: Determine the State Machine Logic
        // Check all possible sensor input combinations and water levels
        if (s[2] == 1'b1) begin
            // Above highest sensor
            state <= 2'b10; // STATE_HIGH
        end else if (s[1] == 1'b1 && s[0] == 1'b1) begin
            // Between upper and middle sensors
            state <= 2'b01; // STATE_MID
        end else if (s[1] == 1'b1 && s[0] == 1'b0) begin
            // Between middle and lower sensors
            state <= 2'b01; // STATE_MID
        end else if (s[1] == 1'b0 && s[0] == 1'b1) begin
            // Between lower sensor and below lower sensor
            state <= 2'b01; // STATE_MID
        end else begin
            // Below lowest sensor
            state <= 2'b00; // STATE_LOW
        end
    end
end

// Step 4: Determine the Flow Rate Outputs
always @(*) begin
    // Determine flow rate outputs based on state and sensor inputs
    // Step 2: Determine the State Machine Logic
    // Check all possible sensor input combinations and water levels
    case (state)
        2'b00: begin // STATE_LOW
            fr2 <= 1'b1;
            fr1 <= 1'b1;
            fr0 <= 1'b1;
            if (prev_state == 2'b00) begin
                // already in STATE_LOW
                dfr <= 1'b1;
            end else begin
                // transitioning to STATE_LOW
                dfr <= 1'b0;
            end
        end
        2'b01: begin // STATE_MID
            if (s[1] == 1'b1 && s[0] == 1'b1) begin
                // Between upper and middle sensors
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b1;
            end else if (s[1] == 1'b1 && s[0] == 1'b0) begin
                // Between middle and lower sensors
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
            end else if (s[1] == 1'b0 && s[0] == 1'b1) begin
                // Between lower sensor and below lower sensor
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
            end else begin
                // Default flow rates
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b0;
            end
            if (prev_state < state) begin
                // increasing flow rate
                dfr <= 1'b1;
            end else begin
                // decreasing flow rate
                dfr <= 1'b0;
            end
        end
        2'b10: begin // STATE_HIGH
            fr2 <= 1'b0;
            fr1 <= 1'b0;
            fr0 <= 1'b0;
            dfr <= 1'b0;
        end
        default: begin
            fr2 <= 1'b0;
            fr1 <= 1'b0;
            fr0 <= 1'b0;
            dfr <= 1'b0;
        end
    endcase
end

// Step 6: Assign Output Signals
// Output signals are already assigned in the case statement above

// Step 7: Test and Verify
// To verify the implementation, a testbench can be used to simulate the module
// and check the output signals for different input combinations.

endmodule