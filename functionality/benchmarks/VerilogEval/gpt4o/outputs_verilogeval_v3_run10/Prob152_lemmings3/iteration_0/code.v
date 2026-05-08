module TopModule (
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

    // Step 2: Define State Encoding using parameters
    parameter WALK_LEFT = 3'b000;
    parameter WALK_RIGHT = 3'b001;
    parameter FALLING_LEFT = 3'b010;
    parameter FALLING_RIGHT = 3'b011;
    parameter DIG_LEFT = 3'b100;
    parameter DIG_RIGHT = 3'b101;

    // Step 3: Define registers for current state and next state
    reg [2:0] state, next_state;

    // Step 3: State Register Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // If areset is active, set state to WALK_LEFT
            state <= WALK_LEFT;
        end else begin
            // Update the state to next_state
            state <= next_state;
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (state)
            WALK_LEFT: begin
                if (!ground)
                    next_state = FALLING_LEFT;
                else if (dig && ground)
                    next_state = DIG_LEFT;
                else if (bump_left)
                    next_state = WALK_RIGHT;
                else
                    next_state = WALK_LEFT;
            end

            WALK_RIGHT: begin
                if (!ground)
                    next_state = FALLING_RIGHT;
                else if (dig && ground)
                    next_state = DIG_RIGHT;
                else if (bump_right)
                    next_state = WALK_LEFT;
                else
                    next_state = WALK_RIGHT;
            end

            FALLING_LEFT: begin
                if (ground)
                    next_state = WALK_LEFT;
                else
                    next_state = FALLING_LEFT;
            end

            FALLING_RIGHT: begin
                if (ground)
                    next_state = WALK_RIGHT;
                else
                    next_state = FALLING_RIGHT;
            end

            DIG_LEFT: begin
                if (!ground)
                    next_state = FALLING_LEFT;
                else
                    next_state = DIG_LEFT;
            end

            DIG_RIGHT: begin
                if (!ground)
                    next_state = FALLING_RIGHT;
                else
                    next_state = DIG_RIGHT;
            end

            default: begin
                next_state = WALK_LEFT;
            end
        endcase
    end

    // Step 5: Output Logic
    always @(*) begin
        // Default all outputs to 0
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;

        case (state)
            WALK_LEFT: walk_left = 1;
            WALK_RIGHT: walk_right = 1;
            FALLING_LEFT, FALLING_RIGHT: aaah = 1;
            DIG_LEFT, DIG_RIGHT: digging = 1;
        endcase
    end

endmodule