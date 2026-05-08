module TopModule (
    input clk,
    input reset,
    input in,
    output reg out
);

// Parameters to define the states
parameter STATE_A = 1'b0;
parameter STATE_B = 1'b1;

// Registers to hold the current and next state
reg current_state, next_state;

// Step 1: Module Declaration
// The module is declared with the required input and output ports.

// Step 2: State Transition Logic
// Always block triggered by the positive edge of the clock or synchronous reset
always @(posedge clk) begin
    if (reset) begin
        // If reset is active, set current_state to STATE_B
        current_state <= STATE_B;
    end else begin
        // Update current_state to next_state
        current_state <= next_state;
    end
end

// Step 3: Next State Logic
// Always block to determine the next state based on current_state and input 'in'
always @(*) begin
    case (current_state)
        STATE_B: begin
            // If current state is STATE_B
            if (in == 0) begin
                next_state = STATE_A; // Transition to STATE_A if in is 0
            end else begin
                next_state = STATE_B; // Remain in STATE_B if in is 1
            end
        end
        STATE_A: begin
            // If current state is STATE_A
            if (in == 0) begin
                next_state = STATE_B; // Transition to STATE_B if in is 0
            end else begin
                next_state = STATE_A; // Remain in STATE_A if in is 1
            end
        end
    endcase
end

// Step 4: Output Logic
// Assign the output based on the current state
always @(*) begin
    case (current_state)
        STATE_B: out = 1; // Output is 1 in STATE_B
        STATE_A: out = 0; // Output is 0 in STATE_A
    endcase
end

endmodule