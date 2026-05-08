// Implementation Step 1: Define the Module Interface
module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Implementation Step 2: Determine the Finite-State Machine (FSM) States
parameter IDLE = 2'b00;
parameter STATE_1 = 2'b01;
parameter STATE_2 = 2'b10;
parameter STATE_3 = 2'b11;
parameter STATE_4 = 2'b10;  // reuse state 2 for the sequence found state

// Implementation Step 3: Implement the State Transitions
reg [1:0] state;
reg [1:0] next_state;

// Implementation Step 4: Implement the Reset Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Implementation Step 4: Reset the FSM to the idle state
        state <= IDLE;
        start_shifting <= 1'b0;
    end else begin
        // Implementation Step 3: Implement the state transitions
        case (state)
            IDLE: begin
                if (data) begin
                    next_state <= STATE_1;
                end else begin
                    next_state <= IDLE;
                end
            end
            STATE_1: begin
                if (data) begin
                    next_state <= STATE_2;
                end else begin
                    next_state <= STATE_3;
                end
            end
            STATE_2: begin
                if (!data) begin
                    next_state <= STATE_3;
                end else begin
                    next_state <= STATE_1;
                end
            end
            STATE_3: begin
                if (data) begin
                    next_state <= STATE_4;
                end else begin
                    next_state <= IDLE;
                end
            end
            STATE_4: begin
                // Implementation Step 5: Set start_shifting to 1 when the sequence is found
                next_state <= STATE_4;
            end
        endcase
        state <= next_state;
        
        // Implementation Step 5: Set start_shifting to 1 when the sequence is found
        if (state == STATE_4) begin
            start_shifting <= 1'b1;
        end else begin
            start_shifting <= 1'b0;
        end
    end
end

endmodule