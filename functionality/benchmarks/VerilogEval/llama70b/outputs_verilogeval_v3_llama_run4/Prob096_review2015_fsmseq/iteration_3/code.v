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
reg seq_found;

// Fix: Added a separate variable reset_r to track the reset state
reg reset_r;

// Implementation Step 4: Implement the Reset Logic
// Fix: Use a separate always block to update the reset_r variable
always @(posedge clk) begin
    if (reset) begin
        reset_r <= 1'b1; // Set reset_r to 1 when reset is asserted
    end else begin
        reset_r <= 1'b0; // Reset reset_r to 0 when reset is not asserted
    end
end

// Fix: Use the reset_r variable to reset the FSM and start_shifting
always @(posedge clk) begin
    if (reset_r) begin
        // Implementation Step 4: Reset the FSM to the idle state
        state <= IDLE;
        seq_found <= 1'b0;
        start_shifting <= 1'b0; // Fix: Reset start_shifting to 0 when reset is asserted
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
                if (!data) begin
                    next_state <= IDLE;
                    seq_found <= 1'b0; // Fix: Reset seq_found to 0 when sequence is no longer detected
                end else begin
                    next_state <= STATE_4;
                end
            end
        endcase
        state <= next_state;
        
        // Implementation Step 5: Set start_shifting to 1 when the sequence is found
        // Fix: Added a separate variable seq_found to track whether the sequence has been found
        if (state == STATE_4 && !seq_found) begin
            seq_found <= 1'b1; // Fix: Set seq_found to 1 when the sequence is found
        end else if (reset_r || state != STATE_4) begin
            seq_found <= 1'b0; // Fix: Reset seq_found to 0 when reset is asserted or sequence is no longer detected
        end
        // Fix: Set start_shifting to 1 when seq_found is 1
        if (seq_found) begin
            start_shifting <= 1'b1;
        end else begin
            start_shifting <= 1'b0; // Fix: Reset start_shifting to 0 when seq_found is 0
        end
    end
end

endmodule