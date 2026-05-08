module TopModule (
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

    // Parameter definitions for state encoding
    parameter WALK_LEFT  = 2'b00;
    parameter WALK_RIGHT = 2'b01;
    parameter FALL       = 2'b10;

    // Registers to hold current and next state
    reg [1:0] state, next_state;
    reg last_direction; // 0 for left, 1 for right

    // Step 3: State Transition Logic
    always @(*) begin
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    next_state = FALL; // Falling when no ground
                end else if (bump_left && bump_right) begin
                    // Fix: Handle simultaneous bumps
                    next_state = WALK_RIGHT; // Change direction on simultaneous bumps
                end else if (bump_left) begin
                    next_state = WALK_RIGHT; // Change direction on left bump
                end else begin
                    next_state = WALK_LEFT; // Continue walking left
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    next_state = FALL; // Falling when no ground
                end else if (bump_left && bump_right) begin
                    // Fix: Handle simultaneous bumps
                    next_state = WALK_LEFT; // Change direction on simultaneous bumps
                end else if (bump_right) begin
                    next_state = WALK_LEFT; // Change direction on right bump
                end else begin
                    next_state = WALK_RIGHT; // Continue walking right
                end
            end

            FALL: begin
                if (ground) begin
                    // Fix: Resume walking in the stored last known direction
                    next_state = (last_direction == 0) ? WALK_LEFT : WALK_RIGHT;
                end else begin
                    next_state = FALL; // Continue falling
                end
            end

            default: begin
                next_state = WALK_LEFT; // Default to walk left
            end
        endcase
    end

    // Step 4: State Register Update
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            state <= WALK_LEFT; // Reset to walk left on asynchronous reset
            last_direction <= 0; // Default direction is left
        end else begin
            state <= next_state; // Update state
            
            // Update last_direction when walking
            if (state == WALK_LEFT) begin
                last_direction <= 0; // Walking left
            end else if (state == WALK_RIGHT) begin
                last_direction <= 1; // Walking right
            end
        end
    end

    // Step 5: Output Logic
    always @(*) begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;

        case (state)
            WALK_LEFT: begin
                walk_left = 1; // Lemming is walking left
            end

            WALK_RIGHT: begin
                walk_right = 1; // Lemming is walking right
            end

            FALL: begin
                aaah = 1; // Lemming is falling, scream "aaah!"
            end
        endcase
    end

endmodule