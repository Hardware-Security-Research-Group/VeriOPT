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

// Step 2: Implement state machine with reset logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // On reset, set state to STATE_BELOW_S0 and assert all outputs
        current_state <= STATE_BELOW_S0;
        fr2 <= 1'b1;
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
    end else begin
        // Step 3: State transitions based on sensor inputs
        case (current_state)
            STATE_ABOVE_S2: begin
                if (s == 3'b111) begin
                    fr2 <= 1'b0;
                    fr1 <= 1'b0;
                    fr0 <= 1'b0;
                    dfr <= 1'b0;
                    current_state <= STATE_ABOVE_S2;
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
                fr0 <= 1'b1;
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

            STATE_BETWEEN_S1_S0: begin
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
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
                fr0 <= 1'b1;
                dfr <= 1'b1;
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

    // Step 4: Update the previous state
    previous_state <= current_state;
end

endmodule