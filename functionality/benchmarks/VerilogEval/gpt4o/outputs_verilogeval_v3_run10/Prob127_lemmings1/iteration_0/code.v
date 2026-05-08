module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: State Encoding
localparam LEFT = 1'b0;
localparam RIGHT = 1'b1;

// Step 3: State Register
reg state, next_state;

// Step 4: State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset)
        state <= LEFT;  // Asynchronous reset to LEFT
    else
        state <= next_state; // Update state to next_state
end

// Step 5: Next State Logic
always @(*) begin
    case (state)
        LEFT: begin
            if (bump_left || (bump_left && bump_right))
                next_state = RIGHT; // Transition to RIGHT if bump_left or both bumped
            else
                next_state = LEFT; // Remain in LEFT
        end
        RIGHT: begin
            if (bump_right || (bump_left && bump_right))
                next_state = LEFT; // Transition to LEFT if bump_right or both bumped
            else
                next_state = RIGHT; // Remain in RIGHT
        end
        default: next_state = LEFT; // Default state
    endcase
end

// Step 6: Output Logic
always @(*) begin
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
            walk_left = 1;
            walk_right = 0;
        end
    endcase
end

endmodule