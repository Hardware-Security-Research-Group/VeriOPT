// Define the module interface
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Define the states and state transitions
parameter STATE_LEFT = 1'b0; // Initial state: walking left
parameter STATE_RIGHT = 1'b1; // State: walking right

// Define the current state and next state registers
reg current_state; // Register to store the current state
reg next_state; // Register to store the next state

// Implement the state machine
always @(posedge clk or posedge areset) begin
    // Fix: Check for asynchronous reset independently of the clk signal
    if (areset) begin
        // Reset the current state to STATE_LEFT when areset is high
        current_state <= STATE_LEFT;
        // Reset next_state to STATE_LEFT when areset is high
        next_state <= STATE_LEFT;
    end else begin
        // Update the current state on the positive edge of the clock
        current_state <= next_state;
        
        // Fix: Move the next state logic to this block to ensure current_state and next_state are updated on the same clock cycle
        case (current_state)
            STATE_LEFT: begin
                // If the current state is STATE_LEFT and bump_right is 1, transition to STATE_RIGHT
                // If the current state is STATE_LEFT and bump_left is 1, transition to STATE_RIGHT
                if (bump_left || bump_right) begin
                    next_state <= STATE_RIGHT;
                end else begin
                    next_state <= STATE_LEFT;
                end
            end
            STATE_RIGHT: begin
                // If the current state is STATE_RIGHT and bump_left is 1, transition to STATE_LEFT
                // If the current state is STATE_RIGHT and bump_right is 1, transition to STATE_LEFT
                if (bump_left || bump_right) begin
                    next_state <= STATE_LEFT;
                end else begin
                    next_state <= STATE_RIGHT;
                end
            end
        endcase
    end
end

// Implement the output logic
always @(current_state) begin
    // Set walk_left to 1 if the current state is STATE_LEFT, otherwise set it to 0
    // Set walk_right to 1 if the current state is STATE_RIGHT, otherwise set it to 0
    case (current_state)
        STATE_LEFT: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
        end
        STATE_RIGHT: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
        end
    endcase
end

endmodule