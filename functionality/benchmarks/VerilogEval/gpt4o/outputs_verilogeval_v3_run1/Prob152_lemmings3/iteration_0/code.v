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

    // Step 2: Define states
    typedef enum logic [2:0] {
        WALK_LEFT = 3'b000,
        WALK_RIGHT = 3'b001,
        FALL_LEFT = 3'b010,
        FALL_RIGHT = 3'b011,
        DIG_LEFT = 3'b100,
        DIG_RIGHT = 3'b101
    } state_t;

    // Step 3: State registers
    reg state_t state, next_state;

    // Step 7: State update logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WALK_LEFT; // Asynchronous reset to WALK_LEFT
        end else begin
            state <= next_state; // Update state to next_state
        end
    end

    // Step 4: State transition logic
    always @(*) begin
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT; // Falling if no ground
                end else if (dig) begin
                    next_state = DIG_LEFT; // Start digging if dig is high
                end else if (bump_left) begin
                    next_state = WALK_RIGHT; // Bump, change direction
                end else begin
                    next_state = WALK_LEFT; // Continue walking left
                end
            end
            WALK_RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT; // Falling if no ground
                end else if (dig) begin
                    next_state = DIG_RIGHT; // Start digging if dig is high
                end else if (bump_right) begin
                    next_state = WALK_LEFT; // Bump, change direction
                end else begin
                    next_state = WALK_RIGHT; // Continue walking right
                end
            end
            FALL_LEFT: begin
                if (ground) begin
                    next_state = WALK_LEFT; // Ground reappeared, walk left
                end else begin
                    next_state = FALL_LEFT; // Continue falling
                end
            end
            FALL_RIGHT: begin
                if (ground) begin
                    next_state = WALK_RIGHT; // Ground reappeared, walk right
                end else begin
                    next_state = FALL_RIGHT; // Continue falling
                end
            end
            DIG_LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT; // Fall if no ground while digging
                end else begin
                    next_state = DIG_LEFT; // Continue digging
                end
            end
            DIG_RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT; // Fall if no ground while digging
                end else begin
                    next_state = DIG_RIGHT; // Continue digging
                end
            end
            default: begin
                next_state = WALK_LEFT; // Default state
            end
        endcase
    end

    // Step 5: Output logic
    always @(*) begin
        walk_left = (state == WALK_LEFT);
        walk_right = (state == WALK_RIGHT);
        aaah = (state == FALL_LEFT) || (state == FALL_RIGHT);
        digging = (state == DIG_LEFT) || (state == DIG_RIGHT);
    end

endmodule