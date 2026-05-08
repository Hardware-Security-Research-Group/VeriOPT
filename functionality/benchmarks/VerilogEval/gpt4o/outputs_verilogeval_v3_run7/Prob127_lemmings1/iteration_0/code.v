// TopModule implementing a simple Lemmings game with a Moore state machine

module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: State Definitions
    parameter LEFT = 1'b0;   // State encoding for walking left
    parameter RIGHT = 1'b1;  // State encoding for walking right

    // Registers to hold the current and next state
    reg state, next_state;

    // Step 3: State Register Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, go to LEFT state
            state <= LEFT;
        end else begin
            // Transition to the next state
            state <= next_state;
        end
    end

    // Step 4: State Transition Logic
    always @(*) begin
        case (state)
            LEFT: begin
                // If in LEFT state and bump_left is 1, transition to RIGHT
                if (bump_left)
                    next_state = RIGHT;
                else
                    next_state = LEFT;
            end
            RIGHT: begin
                // If in RIGHT state and bump_right is 1, transition to LEFT
                if (bump_right)
                    next_state = LEFT;
                else
                    next_state = RIGHT;
            end
            default: next_state = LEFT; // Default state
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        // Output logic based on the current state
        case (state)
            LEFT: begin
                walk_left = 1;
                walk_right = 0;
            end
            RIGHT: begin
                walk_left = 0;
                walk_right = 1;
            end
            default: begin
                walk_left = 0;
                walk_right = 0;
            end
        endcase
    end

endmodule