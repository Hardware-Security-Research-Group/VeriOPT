// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    input data, 
    output reg start_shifting
);

// Step 2: Determine the finite-state machine (FSM) states
parameter IDLE = 4'd0, 
           SEQ_1 = 4'd1, 
           SEQ_11 = 4'd2, 
           SEQ_110 = 4'd3, 
           SEQ_FOUND = 4'd4;

// Define the current state and next state of the FSM
reg [3:0] current_state, next_state;

// Step 3: Define the state transition logic
always @(*) begin
    // Default next state is the current state
    next_state = current_state;
    
    // Transition logic
    case (current_state)
        IDLE: begin
            // If data is 1, move to SEQ_1 state
            if (data) next_state = SEQ_1;
        end
        SEQ_1: begin
            // If data is 1, move to SEQ_11 state
            if (data) next_state = SEQ_11;
            // If data is 0, stay in IDLE state
            else next_state = IDLE;
        end
        SEQ_11: begin
            // If data is 0, move to SEQ_110 state
            if (!data) next_state = SEQ_110;
            // If data is 1, stay in SEQ_1 state
            else next_state = SEQ_1;
        end
        SEQ_110: begin
            // If data is 1, move to SEQ_FOUND state
            if (data) next_state = SEQ_FOUND;
            // If data is 0, stay in IDLE state
            else next_state = IDLE;
        end
        SEQ_FOUND: begin
            // Stay in SEQ_FOUND state
            next_state = SEQ_FOUND;
        end
    endcase
end

// Step 4: Implement the reset logic
always @(posedge clk) begin
    // If reset is high, reset the FSM to IDLE state
    if (reset) current_state <= IDLE;
    // Otherwise, update the current state
    else current_state <= next_state;
end

// Step 5: Implement the output logic
always @(*) begin
    // If the current state is SEQ_FOUND, set start_shifting to 1
    if (current_state == SEQ_FOUND) start_shifting = 1'b1;
    // Otherwise, set start_shifting to 0
    else start_shifting = 1'b0;
end

// Step 6: Define the sequential logic
// Already implemented in the always blocks above

endmodule