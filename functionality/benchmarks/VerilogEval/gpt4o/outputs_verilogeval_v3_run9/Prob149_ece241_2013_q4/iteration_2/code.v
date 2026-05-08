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

    // State transition logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Synchronous reset - set to STATE_LOW and assert all outputs
            current_state <= STATE_LOW;   // Ensure reset sets state to STATE_LOW
            previous_state <= STATE_LOW;  // Ensure reset sets previous state to STATE_LOW
            fr0 <= 1;
            fr1 <= 1;
            fr2 <= 1;
            dfr <= 0;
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
                fr2 = 1;  // Fix: Ensure fr2 is asserted in STATE_LOW
            end
        endcase

        // Set supplemental flow control based on state changes
        case ({previous_state, current_state})
            {STATE_LOW, STATE_MID_LOW},
            {STATE_LOW, STATE_MID_HIGH},
            {STATE_LOW, STATE_HIGH},
            {STATE_MID_LOW, STATE_MID_HIGH},
            {STATE_MID_LOW, STATE_HIGH},
            {STATE_MID_HIGH, STATE_HIGH}: dfr = 1;  // Fix: Correct dfr logic for upward transitions
            default: dfr = 0;
        endcase
    end

endmodule