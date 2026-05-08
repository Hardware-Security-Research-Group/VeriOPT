module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Parameter definitions for state encoding
parameter IDLE  = 3'b000;
parameter S1    = 3'b001;
parameter S11   = 3'b010;
parameter S110  = 3'b011;
parameter S1101 = 3'b100;

// Register to hold the current and next states
reg [2:0] state;
reg [2:0] next_state;

// Step 3: Sequential logic for state transition and reset handling
always @(posedge clk) begin
    if (reset) begin
        // Sub-step 3a: If reset is active high, go to IDLE state and clear start_shifting
        state <= IDLE;
        start_shifting <= 0;
    end else begin
        // Sub-step 3b: Transition to the next state
        state <= next_state;
    end
end

// Step 4: Combinational logic for next state determination
always @(*) begin
    case (state)
        IDLE: begin
            // Sub-step 4a: Transition logic from IDLE
            if (data)
                next_state = S1;
            else
                next_state = IDLE;
        end
        S1: begin
            // Sub-step 4a: Transition logic from S1
            if (data)
                next_state = S11;
            else
                next_state = IDLE;
        end
        S11: begin
            // Sub-step 4a: Transition logic from S11
            if (!data)
                next_state = S110;
            else
                next_state = S11;
        end
        S110: begin
            // Sub-step 4a: Transition logic from S110
            if (data)
                next_state = S1101;
            else
                next_state = IDLE;
        end
        S1101: begin
            // Sub-step 4a: Once in S1101, stay in S1101
            next_state = S1101;
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

// Step 5: Output logic
always @(posedge clk) begin
    if (reset) begin
        // Reset logic for start_shifting
        start_shifting <= 0;
    end else if (state == S1101) begin
        // Sub-step 5a: Set start_shifting when the sequence "1101" is detected
        start_shifting <= 1;
    end
end

endmodule