module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

    // Step 2: State Encoding
    typedef enum reg [1:0] {
        LEFT = 2'b00,       // Walking left
        RIGHT = 2'b01,      // Walking right
        FALL_LEFT = 2'b10,  // Falling after walking left
        FALL_RIGHT = 2'b11  // Falling after walking right
    } state_t;

    state_t state, next_state;

    // Step 3: State Transition Logic
    always @(*) begin
        case (state)
            LEFT: begin
                if (!ground)
                    next_state = FALL_LEFT; // Falling if no ground
                else if (bump_left)
                    next_state = RIGHT; // Switch direction on bump
                else
                    next_state = LEFT; // Continue walking left
            end

            RIGHT: begin
                if (!ground)
                    next_state = FALL_RIGHT; // Falling if no ground
                else if (bump_right)
                    next_state = LEFT; // Switch direction on bump
                else
                    next_state = RIGHT; // Continue walking right
            end

            FALL_LEFT: begin
                if (ground)
                    next_state = LEFT; // Resume walking left when ground reappears
                else
                    next_state = FALL_LEFT; // Continue falling
            end

            FALL_RIGHT: begin
                if (ground)
                    next_state = RIGHT; // Resume walking right when ground reappears
                else
                    next_state = FALL_RIGHT; // Continue falling
            end

            default: next_state = LEFT; // Default to LEFT state
        endcase
    end

    // Step 4: State Update Logic
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= LEFT; // Reset to LEFT state
        else
            state <= next_state; // Update state
    end

    // Step 5: Output Logic
    always @(*) begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;

        case (state)
            LEFT: walk_left = 1; // Walking left
            RIGHT: walk_right = 1; // Walking right
            FALL_LEFT, FALL_RIGHT: aaah = 1; // Falling
        endcase
    end

endmodule