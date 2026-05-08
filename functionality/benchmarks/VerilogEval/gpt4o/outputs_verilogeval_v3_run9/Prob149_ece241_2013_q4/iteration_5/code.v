module TopModule (
    input clk,         // Clock signal
    input reset,       // Active-high synchronous reset
    input [2:0] s,     // 3-bit input from sensors
    output reg fr2,    // Output for flow rate control
    output reg fr1,    // Output for flow rate control
    output reg fr0,    // Output for flow rate control
    output reg dfr     // Output for supplemental flow control
);

    // State encoding using local parameters
    localparam STATE_HIGH = 2'b00;
    localparam STATE_MID_HIGH = 2'b01;
    localparam STATE_MID_LOW = 2'b10;
    localparam STATE_LOW = 2'b11;

    // Registers to hold current and previous states
    reg [1:0] current_state, previous_state;

    // State transition logic with synchronous reset
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset logic: Initialize all state variables and outputs
            current_state <= STATE_LOW;
            previous_state <= STATE_LOW;
            fr0 <= 1;
            fr1 <= 1;
            fr2 <= 1;
            dfr <= 1;  // Ensure dfr is also asserted on reset
        end else begin
            // Capture previous state
            previous_state <= current_state;

            // Determine the current state based on input sensors
            case (s)
                3'b111: current_state <= STATE_HIGH;      // All sensors high
                3'b011: current_state <= STATE_MID_HIGH;  // Two sensors high
                3'b001: current_state <= STATE_MID_LOW;   // One sensor high
                3'b000: current_state <= STATE_LOW;       // No sensors high
                default: current_state <= current_state;  // Remain in the current state
            endcase
        end
    end

    // Output logic based on current and previous states
    always @(*) begin
        // Default all outputs to zero
        fr0 = 0;
        fr1 = 0;
        fr2 = 0;
        dfr = 0;

        // Set outputs based on current state
        case (current_state)
            STATE_HIGH: begin
                // No outputs asserted
            end
            STATE_MID_HIGH: begin
                fr0 = 1;  // Nominal flow rate
            end
            STATE_MID_LOW: begin
                fr0 = 1;
                fr1 = 1;  // Increased flow rate
            end
            STATE_LOW: begin
                fr0 = 1;
                fr1 = 1;
                fr2 = 1;  // Ensure fr2 is asserted in STATE_LOW
            end
        endcase

        // Set supplemental flow control based on state changes
        // Adjusted conditions for asserting dfr
        if ((previous_state == STATE_LOW && current_state != STATE_LOW) ||
            (previous_state == STATE_MID_LOW && current_state > STATE_MID_LOW) ||
            (previous_state == STATE_MID_HIGH && current_state == STATE_HIGH)) begin
            dfr = 1;
        end else begin
            dfr = 0;
        end
    end

endmodule