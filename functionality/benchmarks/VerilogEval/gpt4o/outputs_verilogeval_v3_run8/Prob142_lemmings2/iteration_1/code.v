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
    parameter LEFT = 2'b00, RIGHT = 2'b01, FALL = 2'b10;
    
    // Step 3: Registers to hold current and next state
    reg [1:0] current_state, next_state;
    reg [1:0] prev_state;  // Register to hold the previous walking state before falling

    // Step 3: State Transition Logic with reset handling
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset state to LEFT on asynchronous reset
            current_state <= LEFT;
        end else begin
            // Transition to next state on clock edge
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    always @(*) begin
        case (current_state)
            LEFT: begin
                if (!ground) begin
                    // Transition to FALL if no ground
                    next_state = FALL;
                    prev_state = LEFT; // Fix: Remember the current walking state
                end else if (bump_left) begin
                    // Switch direction to RIGHT if bumped left
                    next_state = RIGHT;
                end else begin
                    // Remain in LEFT state
                    next_state = LEFT;
                end
            end

            RIGHT: begin
                if (!ground) begin
                    // Transition to FALL if no ground
                    next_state = FALL;
                    prev_state = RIGHT; // Fix: Remember the current walking state
                end else if (bump_right) begin
                    // Switch direction to LEFT if bumped right
                    next_state = LEFT;
                end else begin
                    // Remain in RIGHT state
                    next_state = RIGHT;
                end
            end

            FALL: begin
                if (ground) begin
                    // Fix: Return to the previous walking state when ground is back
                    next_state = prev_state;
                end else begin
                    // Stay in FALL state
                    next_state = FALL;
                end
            end

            default: begin
                // Default to LEFT state
                next_state = LEFT;
            end
        endcase
    end

    // Step 5: Output Logic based on current state
    always @(*) begin
        case (current_state)
            LEFT: begin
                walk_left = 1;
                walk_right = 0;
                aaah = 0;
            end

            RIGHT: begin
                walk_left = 0;
                walk_right = 1;
                aaah = 0;
            end

            FALL: begin
                walk_left = 0;
                walk_right = 0;
                aaah = 1;
            end

            default: begin
                walk_left = 1;
                walk_right = 0;
                aaah = 0;
            end
        endcase
    end

endmodule