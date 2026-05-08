// Step 1: Define the states of the finite state machine
// Define two states: walking left (STATE_LEFT) and walking right (STATE_RIGHT)
// Define the initial state as walking left (STATE_LEFT)
`define STATE_LEFT 0
`define STATE_RIGHT 1

// Step 2: Define the inputs and outputs of the finite state machine
// Define the inputs: bump_left, bump_right
// Define the outputs: walk_left, walk_right

module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 3: Define the state transition logic
// If the current state is STATE_LEFT and bump_left is 1, transition to STATE_RIGHT
// If the current state is STATE_LEFT and bump_right is 1, transition to STATE_RIGHT
// If the current state is STATE_RIGHT and bump_left is 1, transition to STATE_LEFT
// If the current state is STATE_RIGHT and bump_right is 1, transition to STATE_LEFT
// If both bump_left and bump_right are 1, transition to the opposite state
reg current_state;
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    // If areset is 1, reset the state machine to STATE_LEFT
    if (areset) begin
        current_state <= `STATE_LEFT;
        walk_left <= 1;
        walk_right <= 0;
    end else begin
        // Step 6: Implement the sequential logic
        case (current_state)
            `STATE_LEFT: begin
                if (bump_left || bump_right) begin
                    current_state <= `STATE_RIGHT;
                    walk_left <= 0;
                    walk_right <= 1;
                end else begin
                    current_state <= `STATE_LEFT;
                    walk_left <= 1;
                    walk_right <= 0;
                end
            end
            `STATE_RIGHT: begin
                if (bump_left || bump_right) begin
                    current_state <= `STATE_LEFT;
                    walk_left <= 1;
                    walk_right <= 0;
                end else begin
                    current_state <= `STATE_RIGHT;
                    walk_left <= 0;
                    walk_right <= 1;
                end
            end
        endcase
    end
end

endmodule