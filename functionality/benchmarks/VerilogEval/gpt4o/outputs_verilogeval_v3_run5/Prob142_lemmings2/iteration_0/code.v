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
                // Resume previous walking direction when ground reappears
                if (walk_left) begin
                    next_state = LEFT;
                end else if (walk_right) begin
                    next_state = RIGHT;
                end else begin
                    next_state = LEFT;  // Default to LEFT if unknown state
                end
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
    end else begin
        current_state <= next_state; // Update current state to next state
    end
end

endmodule