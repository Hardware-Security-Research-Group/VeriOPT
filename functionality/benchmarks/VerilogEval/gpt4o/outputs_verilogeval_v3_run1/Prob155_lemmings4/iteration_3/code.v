module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

    // State definition
    parameter WALK_LEFT = 3'b000;
    parameter WALK_RIGHT = 3'b001;
    parameter FALLING = 3'b010;
    parameter DIGGING = 3'b011;
    parameter SPLATTERED = 3'b100;

    // State and counter registers
    reg [2:0] state, next_state;
    reg [4:0] fall_count; // Ensure fall_count is 5 bits to count up to 20

    // State transition logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset state and fall_count correctly
            state <= WALK_LEFT;
            fall_count <= 5'd0;
        end else begin
            state <= next_state;
            // Increment fall_count only if in FALLING state
            if (state == FALLING)
                fall_count <= fall_count + 1;
            else
                fall_count <= 5'd0;
        end
    end

    always @(*) begin
        next_state = state; // Default to remain in the current state
        case (state)
            WALK_LEFT: begin
                // Prioritize falling over digging and direction change
                if (!ground)
                    next_state = FALLING; // Ground disappeared
                else if (dig)
                    next_state = DIGGING; // Start digging
                else if (bump_left || (bump_left && bump_right))
                    next_state = WALK_RIGHT; // Bumped, change direction
                else
                    next_state = WALK_LEFT;
            end
            WALK_RIGHT: begin
                // Prioritize falling over digging and direction change
                if (!ground)
                    next_state = FALLING; // Ground disappeared
                else if (dig)
                    next_state = DIGGING; // Start digging
                else if (bump_right || (bump_left && bump_right))
                    next_state = WALK_LEFT; // Bumped, change direction
                else
                    next_state = WALK_RIGHT;
            end
            FALLING: begin
                if (ground) begin
                    if (fall_count > 20)
                        next_state = SPLATTERED; // Transition to SPLATTERED if fall_count > 20
                    else if (state == WALK_LEFT)
                        next_state = WALK_LEFT; // Resume walking left
                    else
                        next_state = WALK_RIGHT; // Resume walking right
                end
            end
            DIGGING: begin
                if (!ground)
                    next_state = FALLING; // Ground disappeared
                else
                    next_state = DIGGING;
            end
            SPLATTERED: begin
                // Remain splattered
            end
        endcase
    end

    // Output logic
    always @(*) begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;

        case (state)
            WALK_LEFT: walk_left = 1;
            WALK_RIGHT: walk_right = 1;
            FALLING: aaah = 1;
            DIGGING: digging = 1;
            SPLATTERED: begin
                // All outputs remain zero
            end
        endcase
    end

endmodule