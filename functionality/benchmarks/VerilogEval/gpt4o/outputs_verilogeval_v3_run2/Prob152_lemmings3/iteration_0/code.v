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

    // Step 1: Define States
    parameter WALK_LEFT = 3'b000,
              WALK_RIGHT = 3'b001,
              DIG_LEFT = 3'b010,
              DIG_RIGHT = 3'b011,
              FALL_LEFT = 3'b100,
              FALL_RIGHT = 3'b101;
              
    // Step 2: Declare Registers
    reg [2:0] state, next_state;

    // Step 4: State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 7: Asynchronous Reset - Initialize to WALK_LEFT
            state <= WALK_LEFT;
        end else begin
            state <= next_state;
        end
    end

    // Step 5: State Transition Conditions
    always @(*) begin
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT; // Falling takes precedence
                end else if (dig) begin
                    next_state = DIG_LEFT; // Digging takes precedence over bump
                end else if (bump_left) begin
                    next_state = WALK_RIGHT; // Change direction on bump
                end else begin
                    next_state = WALK_LEFT; // Continue walking left
                end
            end

            WALK_RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT; // Falling takes precedence
                end else if (dig) begin
                    next_state = DIG_RIGHT; // Digging takes precedence over bump
                end else if (bump_right) begin
                    next_state = WALK_LEFT; // Change direction on bump
                end else begin
                    next_state = WALK_RIGHT; // Continue walking right
                end
            end

            DIG_LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT; // Start falling if no ground
                end else begin
                    next_state = DIG_LEFT; // Continue digging
                end
            end

            DIG_RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT; // Start falling if no ground
                end else begin
                    next_state = DIG_RIGHT; // Continue digging
                end
            end

            FALL_LEFT: begin
                if (ground) begin
                    next_state = WALK_LEFT; // Resume walking left when ground reappears
                end else begin
                    next_state = FALL_LEFT; // Continue falling
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    next_state = WALK_RIGHT; // Resume walking right when ground reappears
                end else begin
                    next_state = FALL_RIGHT; // Continue falling
                end
            end

            default: begin
                next_state = WALK_LEFT; // Default state
            end
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        walk_left = (state == WALK_LEFT);
        walk_right = (state == WALK_RIGHT);
        aaah = (state == FALL_LEFT) || (state == FALL_RIGHT);
        digging = (state == DIG_LEFT) || (state == DIG_RIGHT);
    end

endmodule