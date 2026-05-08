module TopModule (
    input wire clk,
    input wire areset,
    input wire bump_left,
    input wire bump_right,
    input wire ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// Step 1: Initialize and define states
parameter LEFT = 2'b00;
parameter RIGHT = 2'b01;
parameter FALL = 2'b10;

reg [1:0] current_state, next_state;
// Added fix: Register to remember the last walking direction before falling
reg last_walk_direction; // 0 for LEFT, 1 for RIGHT

// Step 2: State Transition Logic
always @(*) begin
    case (current_state)
        LEFT: begin
            if (!ground) begin
                next_state = FALL;  // Falling due to lack of ground
            end else if (bump_left || (bump_left && bump_right)) begin
                next_state = RIGHT; // Bumped left so go right
            end else begin
                next_state = LEFT;  // Continue walking left
            end
        end
        RIGHT: begin
            if (!ground) begin
                next_state = FALL;  // Falling due to lack of ground
            end else if (bump_right || (bump_left && bump_right)) begin
                next_state = LEFT;  // Bumped right so go left
            end else begin
                next_state = RIGHT; // Continue walking right
            end
        end
        FALL: begin
            if (ground) begin
                // Fix: Resume the previous walking direction when ground reappears
                next_state = last_walk_direction ? RIGHT : LEFT;
            end else begin
                next_state = FALL;  // Continue falling
            end
        end
        default: begin
            next_state = LEFT;  // Default state
        end
    endcase
end

// Step 3: Output Logic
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

// Step 4: Sequential Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= LEFT; // Asynchronous reset to LEFT
        last_walk_direction <= 0; // Fix: Default to LEFT on reset
    end else begin
        current_state <= next_state; // Update current state to next state
        // Fix: Track last walking direction on ground
        if (ground) begin
            last_walk_direction <= (next_state == RIGHT);
        end
    end
end

endmodule