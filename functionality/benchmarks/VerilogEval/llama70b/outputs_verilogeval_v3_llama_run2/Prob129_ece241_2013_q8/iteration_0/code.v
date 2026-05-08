module TopModule(
    input  clk,
    input  aresetn,
    input  x,
    output reg z
);

// **Step 1: Define the states of the finite state machine**
reg [1:0] state; // 2-bit register to hold the current state
parameter IDLE = 2'b00; // Idle state
parameter STATE_10 = 2'b01; // State after detecting "10"
parameter STATE_101 = 2'b10; // State after detecting "101"

// **Step 2: Determine the state transitions**
always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin // **Step 4: Implement the asynchronous reset**
        // Reset the FSM to the initial state (IDLE)
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                if (x == 1) begin
                    // Transition to STATE_10 if x = 1
                    state <= STATE_10;
                end else begin
                    // Stay in IDLE if x = 0
                    state <= IDLE;
                end
            end
            STATE_10: begin
                if (x == 0) begin
                    // Transition to STATE_101 if x = 0
                    state <= STATE_101;
                end else begin
                    // Transition back to STATE_10 if x = 1 (to recognize overlapping sequences)
                    state <= STATE_10;
                end
            end
            STATE_101: begin
                if (x == 1) begin
                    // Transition back to STATE_10 if x = 1 (to recognize overlapping sequences)
                    state <= STATE_10;
                end else begin
                    // Transition back to IDLE if x = 0
                    state <= IDLE;
                end
            end
        endcase
    end
end

// **Step 3: Define the output signal z**
always @(posedge clk or negedge aresetn) begin
    if (!aresetn) begin
        // Reset z to 0
        z <= 0;
    end else begin
        case (state)
            STATE_101: begin
                // Assert z to 1 when the sequence "101" is detected
                z <= 1;
            end
            default: begin
                // Deassert z to 0 otherwise
                z <= 0;
            end
        endcase
    end
end

// **Step 5: Implement the sequential logic**
// Implemented above in the always blocks

// **Step 6: Connect the input and output ports**
// Already connected in the module definition

endmodule