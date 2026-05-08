// Step 1: Define the states of the finite state machine
// Define two states: walking left (STATE_LEFT) and walking right (STATE_RIGHT)
// Define the initial state as walking left (STATE_LEFT)
`define STATE_LEFT 0
`define STATE_RIGHT 1

module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

reg current_state;
initial current_state = `STATE_LEFT; // Initialize current_state with default value
initial walk_left = 1; // Initialize walk_left to 1
initial walk_right = 0; // Initialize walk_right to 0

// Step 3: Define the state transition logic
// If the current state is STATE_LEFT and bump_left is 1, transition to STATE_RIGHT
// If the current state is STATE_LEFT and bump_right is 1, transition to STATE_RIGHT
// If the current state is STATE_RIGHT and bump_left is 1, transition to STATE_LEFT
// If the current state is STATE_RIGHT and bump_right is 1, transition to STATE_LEFT
// If both bump_left and bump_right are 1, transition to the opposite state
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    // If areset is 1, reset the state machine to STATE_LEFT
    if (areset) begin
        // Fix: Implement asynchronous reset
        current_state <= `STATE_LEFT;
        walk_left <= 1;
        walk_right <= 0;
    end else begin
        // Step 6: Implement the sequential logic
        case (current_state)
            `STATE_LEFT: begin
                if (bump_left && bump_right) begin
                    // Transition to STATE_RIGHT if both bump_left and bump_right are 1
                    current_state <= `STATE_RIGHT;
                end else if (bump_left || bump_right) begin
                    // Transition to STATE_RIGHT if bump_left or bump_right is 1
                    current_state <= `STATE_RIGHT;
                end else begin
                    // Stay in STATE_LEFT if neither bump_left nor bump_right is 1
                    current_state <= `STATE_LEFT;
                end
            end
            `STATE_RIGHT: begin
                if (bump_left && bump_right) begin
                    // Transition to STATE_LEFT if both bump_left and bump_right are 1
                    current_state <= `STATE_LEFT;
                end else if (bump_left || bump_right) begin
                    // Transition to STATE_LEFT if bump_left or bump_right is 1
                    current_state <= `STATE_LEFT;
                end else begin
                    // Stay in STATE_RIGHT if neither bump_left nor bump_right is 1
                    current_state <= `STATE_RIGHT;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
// If the current state is STATE_LEFT, set walk_left to 1 and walk_right to 0
// If the current state is STATE_RIGHT, set walk_left to 0 and walk_right to 1
always @(posedge clk) begin
    // Fix: Implement output logic based on current state at the positive edge of the clock
    if (current_state == `STATE_LEFT) begin
        walk_left <= 1;
        walk_right <= 0;
    end else begin
        walk_left <= 0;
        walk_right <= 1;
    end
end

endmodule