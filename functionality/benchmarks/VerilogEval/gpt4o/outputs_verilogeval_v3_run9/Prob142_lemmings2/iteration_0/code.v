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

    // Step 1: Define state parameters
    parameter LEFT = 2'b00;
    parameter RIGHT = 2'b01;
    parameter FALL_LEFT = 2'b10;
    parameter FALL_RIGHT = 2'b11;

    // Step 2: Declare state and next_state registers
    reg [1:0] state, next_state;

    // Step 3: State register logic
    // Update the state on the positive edge of clk or positive edge of areset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Asynchronous reset logic
            state <= LEFT;  // Initialize to walk left
        end else begin
            state <= next_state;
        end
    end

    // Step 4: Next-state logic based on current state, bumps, and ground
    always @(*) begin
        case (state)
            LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT;  // Transition to falling state
                end else if (bump_left) begin
                    next_state = RIGHT;  // Switch to walking right
                end else begin
                    next_state = LEFT;  // Continue walking left
                end
            end

            RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT;  // Transition to falling state
                end else if (bump_right) begin
                    next_state = LEFT;  // Switch to walking left
                end else begin
                    next_state = RIGHT;  // Continue walking right
                end
            end

            FALL_LEFT: begin
                if (ground) begin
                    next_state = LEFT;  // Resume walking left
                end else begin
                    next_state = FALL_LEFT;  // Continue falling
                end
            end

            FALL_RIGHT: begin
                if (ground) begin
                    next_state = RIGHT;  // Resume walking right
                end else begin
                    next_state = FALL_RIGHT;  // Continue falling
                end
            end

            default: begin
                next_state = LEFT;  // Default state
            end
        endcase
    end

    // Step 5: Output logic based on current state
    always @(*) begin
        walk_left = (state == LEFT);
        walk_right = (state == RIGHT);
        aaah = (state == FALL_LEFT || state == FALL_RIGHT);
    end

endmodule