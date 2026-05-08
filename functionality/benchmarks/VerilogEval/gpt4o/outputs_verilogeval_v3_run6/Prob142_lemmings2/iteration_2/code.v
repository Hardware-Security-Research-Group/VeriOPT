// Verilog code implementing the Lemmings game behavior using a Moore state machine

// Module Definition
module TopModule (
    input clk,        // Clock signal
    input areset,     // Asynchronous reset signal (active high)
    input bump_left,  // Bump on the left side
    input bump_right, // Bump on the right side
    input ground,     // Ground presence signal
    output reg walk_left,  // Walk left output
    output reg walk_right, // Walk right output
    output reg aaah        // Falling output
);

    // State Definitions
    typedef enum logic [1:0] {
        LEFT = 2'b00,      // Walking left
        RIGHT = 2'b01,     // Walking right
        FALL_LEFT = 2'b10, // Falling while walking left
        FALL_RIGHT = 2'b11 // Falling while walking right
    } state_t;

    // State Register
    state_t current_state, next_state;

    // State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Asynchronous reset to go to the LEFT state
            current_state <= LEFT;
        end else begin
            // Update state on clock edge
            current_state <= next_state;
        end
    end

    // Next State Logic
    always @(*) begin
        // Fix: Ensure proper handling of simultaneous bumps
        case (current_state)
            LEFT: begin
                if (!ground) begin
                    next_state = FALL_LEFT; // Fall if no ground
                end else if (bump_left || bump_right) begin
                    next_state = RIGHT; // Change direction if either bump occurs
                end else begin
                    next_state = LEFT; // Continue walking left
                end
            end
            RIGHT: begin
                if (!ground) begin
                    next_state = FALL_RIGHT; // Fall if no ground
                end else if (bump_left || bump_right) begin
                    next_state = LEFT; // Change direction if either bump occurs
                end else begin
                    next_state = RIGHT; // Continue walking right
                end
            end
            FALL_LEFT: begin
                if (ground) begin
                    next_state = LEFT; // Resume walking left when ground appears
                end else begin
                    next_state = FALL_LEFT; // Continue falling
                end
            end
            FALL_RIGHT: begin
                if (ground) begin
                    next_state = RIGHT; // Resume walking right when ground appears
                end else begin
                    next_state = FALL_RIGHT; // Continue falling
                end
            end
            default: next_state = LEFT; // Default state
        endcase
    end

    // Output Logic
    always @(*) begin
        // Fix: Ensure only one of walk_left or walk_right is high
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;

        case (current_state)
            LEFT: walk_left = 1'b1;
            RIGHT: walk_right = 1'b1;
            FALL_LEFT, FALL_RIGHT: aaah = 1'b1;
        endcase
    end

endmodule