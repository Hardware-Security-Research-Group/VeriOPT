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

// Fix: Initialize the current_state variable to the IDLE state at the beginning of the simulation
initial begin
    current_state = IDLE;
end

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
        default: begin
            // Fix: Added default case to handle unknown states
            next_state = IDLE;
        end
    endcase
end

// Step 4: Implement the Reset Logic
// Fix: Modified the reset logic to only check the reset signal on the positive edge of the clock
always @(posedge clk) begin
    // Fix: Reset the state machine to the IDLE state when reset is asserted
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
    // Fix: Added debug statement to print the current state, next state, and reset signal
    $display("Current state: %d, Next state: %d, Reset: %d", current_state, next_state, reset);
end

endmodule