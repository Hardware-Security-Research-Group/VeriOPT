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
        // Fix 1: Ensure reset logic sets FSM to IDLE and clears start_shifting
        state <= IDLE;
        start_shifting <= 0;
    end else begin
        state <= next_state;
    end
end

// Step 4: Combinational logic for next state determination
always @(*) begin
    case (state)
        IDLE: begin
            // Fix 2: Correct transition logic from IDLE
            if (data)
                next_state = S1;
            else
                next_state = IDLE;
        end
        S1: begin
            // Fix 2: Correct transition logic from S1
            if (data)
                next_state = S11;
            else
                next_state = IDLE;
        end
        S11: begin
            // Fix 2: Correct transition logic from S11
            if (!data)
                next_state = S110;
            else
                next_state = S11;
        end
        S110: begin
            // Fix 2: Correct transition logic from S110
            if (data)
                next_state = S1101;
            else
                next_state = IDLE;
        end
        S1101: begin
            // Fix 2: Once in S1101, stay in S1101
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
        // Fix 1: Ensure reset logic for start_shifting
        start_shifting <= 0;
    end else if (state == S1101 && !start_shifting) begin
        // Fix 3: Set start_shifting correctly when the sequence "1101" is detected
        start_shifting <= 1;
    end
end

endmodule