module TopModule(
    input clk,
    input reset,
    input [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// States definition
parameter STATE_ABOVE_S2 = 2'b00;
parameter STATE_BETWEEN_S2_S1 = 2'b01;
parameter STATE_BETWEEN_S1_S0 = 2'b10;
parameter STATE_BELOW_S0 = 2'b11;

// Registers for state tracking
reg [1:0] current_state;
reg [1:0] previous_state;

// Synchronous reset and state machine implementation
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure synchronous reset logic
        current_state <= STATE_BELOW_S0; // Reset to lowest state
        fr2 <= 1'b1; // All outputs asserted
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
    end else begin
        // State transitions based on sensor inputs
        case (current_state)
            STATE_ABOVE_S2: begin
                if (s == 3'b111) begin
                    // Fix: Add correct output logic for above s[2]
                    fr2 <= 1'b0;
                    fr1 <= 1'b0;
                    fr0 <= 1'b0;
                    dfr <= 1'b0;
                end else if (s == 3'b011) begin
                    current_state <= STATE_BETWEEN_S2_S1;
                end else if (s == 3'b001) begin
                    current_state <= STATE_BETWEEN_S1_S0;
                end else begin
                    current_state <= STATE_BELOW_S0;
                end
            end

            STATE_BETWEEN_S2_S1: begin
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b1; // Nominal flow rate for between s[2] and s[1]
                // Fix: Correct dfr logic for rising water level
                dfr <= (previous_state == STATE_BELOW_S0 || previous_state == STATE_BETWEEN_S1_S0) ? 1'b1 : 1'b0;
                if (s == 3'b111) begin
                    current_state <= STATE_ABOVE_S2;
                end else if (s == 3'b011) begin
                    current_state <= STATE_BETWEEN_S2_S1;
                end else if (s == 3'b001) begin
                    current_state <= STATE_BETWEEN_S1_S0;
                end else begin
                    current_state <= STATE_BELOW_S0;
                end
            end

            STATE_BETWEEN_S1_S0: begin
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1; // Nominal flow rate for between s[1] and s[0]
                // Fix: Correct dfr logic for rising water level
                dfr <= (previous_state == STATE_BELOW_S0) ? 1'b1 : 1'b0;
                if (s == 3'b111) begin
                    current_state <= STATE_ABOVE_S2;
                end else if (s == 3'b011) begin
                    current_state <= STATE_BETWEEN_S2_S1;
                end else if (s == 3'b001) begin
                    current_state <= STATE_BETWEEN_S1_S0;
                end else begin
                    current_state <= STATE_BELOW_S0;
                end
            end

            STATE_BELOW_S0: begin
                fr2 <= 1'b1;
                fr1 <= 1'b1;
                fr0 <= 1'b1; // Maximum flow rate below s[0]
                dfr <= 1'b1; // Supplemental flow valve opened
                if (s == 3'b111) begin
                    current_state <= STATE_ABOVE_S2;
                end else if (s == 3'b011) begin
                    current_state <= STATE_BETWEEN_S2_S1;
                end else if (s == 3'b001) begin
                    current_state <= STATE_BETWEEN_S1_S0;
                end else begin
                    current_state <= STATE_BELOW_S0;
                end
            end
        endcase
    end

    // Update the previous state
    previous_state <= current_state;
end

endmodule