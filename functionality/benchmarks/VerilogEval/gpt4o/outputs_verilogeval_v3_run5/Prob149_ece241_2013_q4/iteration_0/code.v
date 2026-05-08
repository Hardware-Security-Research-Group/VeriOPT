module TopModule (
    input clk,
    input reset,
    input [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// State parameters
localparam state_above_s2    = 2'b00;
localparam state_between_s2_s1 = 2'b01;
localparam state_between_s1_s0 = 2'b10;
localparam state_below_s0    = 2'b11;

// Registers to track current and previous states
reg [1:0] current_state;
reg [1:0] previous_state;

// Step 4: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Reset Logic
        current_state <= state_below_s0;
        previous_state <= state_below_s0;
    end else begin
        // Update previous state
        previous_state <= current_state;

        // Determine current state based on sensor inputs
        case (s)
            3'b111: current_state <= state_above_s2;
            3'b011: current_state <= state_between_s2_s1;
            3'b001: current_state <= state_between_s1_s0;
            3'b000: current_state <= state_below_s0;
            default: current_state <= state_below_s0; // Default case
        endcase
    end
end

// Step 6: Output Logic for Flow Rates
always @(*) begin
    // Default output values
    fr2 = 1'b0;
    fr1 = 1'b0;
    fr0 = 1'b0;
    dfr = 1'b0;

    case (current_state)
        state_above_s2: begin
            // No flow rate outputs are asserted
            fr2 = 1'b0;
            fr1 = 1'b0;
            fr0 = 1'b0;
        end
        state_between_s2_s1: begin
            // Nominal flow rate
            fr0 = 1'b1;
        end
        state_between_s1_s0: begin
            // Nominal flow rate
            fr0 = 1'b1;
            fr1 = 1'b1;
        end
        state_below_s0: begin
            // All flow rate outputs are asserted
            fr0 = 1'b1;
            fr1 = 1'b1;
            fr2 = 1'b1;
        end
    endcase

    // Determine if dfr should be asserted
    if (current_state > previous_state) begin
        // If the previous level was lower than the current level, assert dfr
        dfr = 1'b1;
    end
end

endmodule