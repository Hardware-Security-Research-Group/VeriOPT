module TopModule(
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 1: Define the module interface
// The module name is TopModule, and the input and output ports are defined as specified

// Step 2: Determine the finite-state machine (FSM) states
parameter IDLE = 4'b0000; // Idle state: waiting for the sequence 1101
parameter STATE1 = 4'b0001; // State 1: received the first '1' of the sequence
parameter STATE2 = 4'b0010; // State 2: received the first '1' and the second '1' of the sequence
parameter STATE3 = 4'b0011; // State 3: received the first '1', second '1', and the '0' of the sequence
parameter STATE4 = 4'b0100; // State 4: received the entire sequence 1101

reg [3:0] current_state; // Register to hold the current state
reg [3:0] next_state; // Register to hold the next state

// Step 3: Implement the FSM logic
always @(*) begin
    // IDLE state
    if (current_state == IDLE) begin
        if (data == 1'b1) begin
            next_state = STATE1; // Transition to STATE1 if data is 1
        end else begin
            next_state = IDLE; // Stay in IDLE if data is 0
        end
    // STATE1
    end else if (current_state == STATE1) begin
        if (data == 1'b1) begin
            next_state = STATE2; // Transition to STATE2 if data is 1
        end else if (data == 1'b0) begin
            next_state = IDLE; // Transition to IDLE if data is 0
        end else begin
            next_state = STATE1; // Stay in STATE1
        end
    // STATE2
    end else if (current_state == STATE2) begin
        if (data == 1'b0) begin
            next_state = STATE3; // Transition to STATE3 if data is 0
        end else if (data == 1'b1) begin
            next_state = IDLE; // Transition to IDLE if data is 1
        end else begin
            next_state = STATE2; // Stay in STATE2
        end
    // STATE3
    end else if (current_state == STATE3) begin
        if (data == 1'b1) begin
            next_state = STATE4; // Transition to STATE4 if data is 1
        end else if (data == 1'b0) begin
            next_state = IDLE; // Transition to IDLE if data is 0
        end else begin
            next_state = STATE3; // Stay in STATE3
        end
    // STATE4
    end else if (current_state == STATE4) begin
        next_state = STATE4; // Stay in STATE4
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Set start_shifting to 1 when the sequence 1101 is detected (i.e., in STATE4)
    if (current_state == STATE4) begin
        start_shifting = 1'b1;
    end else begin
        start_shifting = 1'b0;
    end
end

// Step 5: Handle reset and clock edge
// Fix 1: Only check for reset on the positive edge of the clock
always @(posedge clk) begin
    if (reset) begin
        // Fix 2: Reset the FSM to IDLE and start_shifting to 0 on reset
        current_state <= IDLE; 
        start_shifting <= 1'b0; 
    end else begin
        // Fix 3: Check if data is valid (0 or 1) before updating the current state
        if (data == 1'b0 || data == 1'b1) begin
            current_state <= next_state; // Update the current state
        end else begin
            current_state <= IDLE; // Transition to IDLE if data is invalid
        end
    end
end

// Fix 4: Add debug statement to print out the current state and the input data at each clock cycle
always @(posedge clk) begin
    $display("Current state: %b, Input data: %b", current_state, data);
end

endmodule