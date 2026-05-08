module TopModule (
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

    // State definitions
    typedef enum reg [1:0] {
        STATE_ABOVE_S2 = 2'b00,
        STATE_BETWEEN_S2_S1 = 2'b01,
        STATE_BETWEEN_S1_S0 = 2'b10,
        STATE_BELOW_S0 = 2'b11
    } state_t;
    
    // Registers for current state and previous level
    reg state_t current_state, previous_level;

    // Fix Reset Logic: Ensure reset initializes all states and outputs correctly
    always @(posedge clk) begin
        if (reset) begin
            // Reset logic: Set state to STATE_BELOW_S0 and assert all outputs
            current_state <= STATE_BELOW_S0;
            previous_level <= STATE_BELOW_S0;
            fr2 <= 1;
            fr1 <= 1;
            fr0 <= 1;
            dfr <= 1;
        end else begin
            // State transition logic based on sensor inputs
            case (s)
                3'b111: current_state <= STATE_ABOVE_S2;
                3'b011: current_state <= STATE_BETWEEN_S2_S1;
                3'b001: current_state <= STATE_BETWEEN_S1_S0;
                default: current_state <= STATE_BELOW_S0;
            endcase
            // Update previous level
            previous_level <= current_state;
        end
    end

    // Fix: Correct `dfr` Logic
    always @(*) begin
        // Default all outputs to zero
        fr2 = 0;
        fr1 = 0;
        fr0 = 0;
        dfr = 0;

        case (current_state)
            STATE_ABOVE_S2: begin
                // No outputs asserted
            end
            STATE_BETWEEN_S2_S1: begin
                fr0 = 1; // Nominal flow rate for level between s[2] and s[1]
            end
            STATE_BETWEEN_S1_S0: begin
                fr0 = 1;
                fr1 = 1; // Nominal flow rate for level between s[1] and s[0]
            end
            STATE_BELOW_S0: begin
                fr0 = 1;
                fr1 = 1;
                fr2 = 1; // Nominal flow rate for level below s[0]
            end
        endcase

        // Fix: Correct logic for `dfr` based on previous level comparison
        // Ensure dfr is set when transitioning from a lower to a higher state
        if (current_state < previous_level) begin
            dfr = 1; // Open Supplemental flow valve if water level is rising
        end
    end

endmodule