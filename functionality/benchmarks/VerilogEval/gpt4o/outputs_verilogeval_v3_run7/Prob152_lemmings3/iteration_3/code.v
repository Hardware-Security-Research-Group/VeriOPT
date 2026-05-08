module TopModule (
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

    // Define state parameters for FSM
    localparam WALK_LEFT  = 3'b000,
               WALK_RIGHT = 3'b001,
               FALL_LEFT  = 3'b010,
               FALL_RIGHT = 3'b011,
               DIG_LEFT   = 3'b100,
               DIG_RIGHT  = 3'b101;

    // State registers
    reg [2:0] current_state, next_state;

    // Always block for state transitions
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Reset state to WALK_LEFT on areset
            current_state <= WALK_LEFT;
        end else begin
            // Update current state to next state
            current_state <= next_state;
        end
    end

    // Always block for next state logic
    always @(*) begin
        // Default next state is the current state
        next_state = current_state;
        
        case (current_state)
            WALK_LEFT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_LEFT if ground is 0
                    next_state = FALL_LEFT;
                end else if (dig) begin
                    // Transition to DIG_LEFT if dig is 1 and ground is 1
                    next_state = DIG_LEFT;
                end else if (bump_left || bump_right) begin
                    // Fix: Transition to WALK_RIGHT if bumped on the left or right
                    next_state = WALK_RIGHT;
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_RIGHT if ground is 0
                    next_state = FALL_RIGHT;
                end else if (dig) begin
                    // Transition to DIG_RIGHT if dig is 1 and ground is 1
                    next_state = DIG_RIGHT;
                end else if (bump_right || bump_left) begin
                    // Fix: Transition to WALK_LEFT if bumped on the right or left
                    next_state = WALK_LEFT;
                end
            end

            FALL_LEFT: begin
                if (ground) begin
                    // Fix: Transition to WALK_LEFT if ground is 1
                    next_state = WALK_LEFT;
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    // Fix: Transition to WALK_RIGHT if ground is 1
                    next_state = WALK_RIGHT;
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_LEFT if ground is 0
                    next_state = FALL_LEFT;
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    // Fix: Transition to FALL_RIGHT if ground is 0
                    next_state = FALL_RIGHT;
                end
            end
        endcase
    end

    // Always block for output logic
    always @(*) begin
        // Default all outputs to 0
        walk_left = 0;
        walk_right = 0;
        aaah = 0;
        digging = 0;

        case (current_state)
            WALK_LEFT: begin
                // Set walk_left high in WALK_LEFT state
                walk_left = 1;
            end

            WALK_RIGHT: begin
                // Set walk_right high in WALK_RIGHT state
                walk_right = 1;
            end

            FALL_LEFT, FALL_RIGHT: begin
                // Set aaah high in FALL_LEFT and FALL_RIGHT states
                aaah = 1;
            end

            DIG_LEFT: begin
                // Set walk_left and digging high in DIG_LEFT state
                walk_left = 1;
                digging = 1;
            end

            DIG_RIGHT: begin
                // Set walk_right and digging high in DIG_RIGHT state
                walk_right = 1;
                digging = 1;
            end
        endcase
    end

endmodule