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

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset Logic - Set state to low water level and assert all outputs
        current_state <= state_below_s0;
        previous_state <= state_below_s0;
        fr2 <= 1'b1;
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
    end else begin
        // Fix: Update previous state
        previous_state <= current_state;

        // Determine current state based on sensor inputs
        case (s)
            3'b111: current_state <= state_above_s2;
            3'b011: current_state <= state_between_s2_s1;
            3'b001: current_state <= state_between_s1_s0;
            3'b000: current_state <= state_below_s0;
            default: current_state <= state_below_s0; // Default case
        endcase

        // Fix: Output Logic for Flow Rates
        case (current_state)
            state_above_s2: begin
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b0;
            end
            state_between_s2_s1: begin
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b1;
            end
            state_between_s1_s0: begin
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
            end
            state_below_s0: begin
                fr2 <= 1'b1;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
            end
        endcase

        // Fix: Determine if dfr should be asserted
        // Assert dfr if the previous state was lower than the current state
        dfr <= ((current_state > previous_state) && (previous_state != state_above_s2)) ? 1'b1 : 1'b0;
    end
end

endmodule