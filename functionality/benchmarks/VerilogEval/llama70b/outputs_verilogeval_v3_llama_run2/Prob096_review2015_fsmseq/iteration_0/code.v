module TopModule(
    input  clk,
    input  reset,
    input  data,
    output reg start_shifting
);

// Step 1: Define the Module Interface
// Module interface defined above

// Step 2: Determine the Finite-State Machine (FSM) States
parameter IDLE = 4'd0, STATE_1 = 4'd1, STATE_2 = 4'd2, STATE_3 = 4'd3, STATE_4 = 4'd4;
reg [3:0] current_state, next_state;

// Step 3: Implement the State Transitions
always @(*) begin
    // Step 3: Implement the state transitions
    case (current_state)
        IDLE: begin
            if (data == 1'b1)
                next_state = STATE_1;
            else
                next_state = IDLE;
        end
        STATE_1: begin
            if (data == 1'b1)
                next_state = STATE_2;
            else
                next_state = IDLE;
        end
        STATE_2: begin
            if (data == 1'b0)
                next_state = STATE_3;
            else
                next_state = IDLE;
        end
        STATE_3: begin
            if (data == 1'b1)
                next_state = STATE_4;
            else
                next_state = IDLE;
        end
        STATE_4: begin
            next_state = STATE_4;
        end
    endcase
end

// Step 4: Implement the Reset Logic
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        current_state <= IDLE;
        start_shifting <= 1'b0;
    end else begin
        current_state <= next_state;
        if (current_state == STATE_4) begin
            start_shifting <= 1'b1;
        end else begin
            start_shifting <= 1'b0;
        end
    end
end

endmodule