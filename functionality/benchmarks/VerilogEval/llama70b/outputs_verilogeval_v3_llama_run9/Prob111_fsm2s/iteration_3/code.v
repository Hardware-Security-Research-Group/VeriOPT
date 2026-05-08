// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Step 2: Define the State Machine States
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 3: Define the State Transition Logic
// Step 3 is more of a planning step, it is not directly implemented in code.
// Instead, we will implement the next state logic in the following steps.

// Step 4: Implement the Reset Logic
reg current_state;
reg next_state;
// Fix: Changed the sensitivity list to only include the positive edge of the clock
always @(posedge clk) begin
    // Step 4a: Implement the synchronous reset logic
    if (!reset) begin
        // Reset the state machine to OFF state
        current_state <= OFF;
    end else begin
        // Step 4b: Update the current state
        current_state <= next_state;
    end
end

// Step 5: Implement the State Transition Logic
always @(*) begin
    // Fix: Added a default value to the next_state
    next_state = current_state; // default value
    // Step 5a: Define the next state based on the current state and inputs
    case (current_state)
        OFF: begin
            // If the current state is OFF and j is 0, stay in OFF state
            if (j == 1'b0) begin
                next_state = OFF;
            end else begin
                // If the current state is OFF and j is 1, transition to ON state
                next_state = ON;
            end
        end
        ON: begin
            // If the current state is ON and k is 0, stay in ON state
            if (k == 1'b0) begin
                next_state = ON;
            end else begin
                // If the current state is ON and k is 1, transition to OFF state
                next_state = OFF;
            end
        end
    endcase
end

// Step 6: Implement the Output Logic
always @(*) begin
    // Step 6a: Set out to 0 when the state machine is in OFF state
    // Step 6b: Set out to 1 when the state machine is in ON state
    case (current_state)
        OFF: out = 1'b0;
        ON: out = 1'b1;
    endcase
end

// Fix: Initialize the current_state and out to avoid potential issues
initial begin
    current_state = OFF;
    out = 1'b0;
end

endmodule