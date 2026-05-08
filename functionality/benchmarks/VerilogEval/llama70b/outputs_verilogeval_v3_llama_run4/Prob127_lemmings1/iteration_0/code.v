module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 1: Define the Module Interface
// The module is already defined with the specified input and output ports

// Step 2: Determine the States of the Finite State Machine
// Define the two states of the finite state machine
reg [1:0] state; // 0: walking left, 1: walking right

// Step 3: Define the State Transition Logic
// Determine the state transition logic based on the input signals
always @(posedge clk or posedge areset) begin
    if (areset) begin // Step 6: Implement the Asynchronous Reset
        // Reset to State 1 (walking left)
        state <= 1'b0;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
    end else begin
        case (state)
            1'b0: begin // State 1: Walking left
                if (bump_left) begin
                    // Transition to State 2 (walking right)
                    state <= 1'b1;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end else if (bump_right) begin
                    // No change in state
                end else begin
                    // No change in state
                end
            end
            1'b1: begin // State 2: Walking right
                if (bump_right) begin
                    // Transition to State 1 (walking left)
                    state <= 1'b0;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end else if (bump_left) begin
                    // No change in state
                end else begin
                    // No change in state
                end
            end
        endcase
    end
end

// Step 4: Implement the State Machine using a Moore State Machine
// The state machine is already implemented using a case statement

// Step 5: Assign Output Signals
// The output signals are already assigned based on the current state

endmodule