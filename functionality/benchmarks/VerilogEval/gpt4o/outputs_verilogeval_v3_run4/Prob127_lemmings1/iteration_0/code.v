module TopModule (
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

    // Step 2: Define State Encoding
    parameter LEFT = 1'b0;   // State when Lemming is walking left
    parameter RIGHT = 1'b1;  // State when Lemming is walking right

    // Step 3: State Register Logic
    reg state, next_state;

    // State register update logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 3: Reset condition - Set state to LEFT
            state <= LEFT;
        end else begin
            // Update state to next_state
            state <= next_state;
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (state)
            LEFT: begin
                if (bump_left) begin
                    // If bumped on the left, switch to RIGHT
                    next_state = RIGHT;
                end else begin
                    // Continue walking LEFT
                    next_state = LEFT;
                end
            end

            RIGHT: begin
                if (bump_right) begin
                    // If bumped on the right, switch to LEFT
                    next_state = LEFT;
                end else begin
                    // Continue walking RIGHT
                    next_state = RIGHT;
                end
            end
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        case (state)
            LEFT: begin
                // Output for walking left
                walk_left = 1;
                walk_right = 0;
            end

            RIGHT: begin
                // Output for walking right
                walk_left = 0;
                walk_right = 1;
            end
        endcase
    end

endmodule