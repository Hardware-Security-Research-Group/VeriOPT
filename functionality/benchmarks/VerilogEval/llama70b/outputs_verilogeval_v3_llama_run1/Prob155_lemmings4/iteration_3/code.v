`timescale 1ns/1ns

// Define the states of the finite state machine
parameter WALK_LEFT = 4'd0;
parameter WALK_RIGHT = 4'd1;
parameter FALLING = 4'd2;
parameter DIGGING = 4'd3;
parameter SPLATTERED = 4'd4;

module TopModule(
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

// Step 1: Define the states of the finite state machine
reg [3:0] current_state;
reg [3:0] next_state;

// Step 2: Determine the state transitions
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            // Step 2: Determine the state transitions
            if (!ground) begin
                // Fix: Handle the falling condition correctly
                next_state = FALLING;
            end else if (dig) begin
                next_state = DIGGING;
            end else if (bump_left) begin
                // Fix: Handle the bump_left condition correctly
                next_state = WALK_RIGHT;
            end else if (bump_right) begin
                // Fix: Handle the bump_right condition correctly
                next_state = WALK_LEFT;
            end else begin
                next_state = WALK_LEFT;
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                // Fix: Handle the falling condition correctly
                next_state = FALLING;
            end else if (dig) begin
                next_state = DIGGING;
            end else if (bump_left) begin
                // Fix: Handle the bump_left condition correctly
                next_state = WALK_LEFT;
            end else if (bump_right) begin
                // Fix: Handle the bump_right condition correctly
                next_state = WALK_RIGHT;
            end else begin
                next_state = WALK_RIGHT;
            end
        end
        FALLING: begin
            if (ground) begin
                // Fix: Handle the falling condition correctly
                if (fall_timer > 20) begin
                    next_state = SPLATTERED;
                end else begin
                    if (current_state == WALK_LEFT) begin
                        next_state = WALK_LEFT;
                    end else begin
                        next_state = WALK_RIGHT;
                    end
                end
            end else begin
                // Fix: Ignore bump signals when falling
                next_state = FALLING;
            end
        end
        DIGGING: begin
            if (!ground) begin
                // Fix: Handle the digging condition correctly
                next_state = FALLING;
            end else if (!dig) begin
                // Fix: Handle the digging condition correctly
                next_state = WALK_LEFT;
            end else begin
                // Fix: Ignore bump signals when digging
                next_state = DIGGING;
            end
        end
        SPLATTERED: begin
            next_state = SPLATTERED;
        end
        default: begin
            next_state = WALK_LEFT;
        end
    endcase
end

// Step 3: Implement the state machine
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 5: Implement the asynchronous reset
        current_state <= WALK_LEFT;
        fall_timer <= 0;
    end else begin
        current_state <= next_state;
        if (current_state == FALLING) begin
            // Fix: Synchronize the fall_timer
            fall_timer <= fall_timer + 1;
        end else begin
            // Fix: Reset the fall_timer when not falling
            fall_timer <= 0;
        end
    end
end

// Step 4: Implement the output signals
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            walk_left <= 1;
            walk_right <= 0;
            aaah <= 0;
            digging <= 0;
        end
        WALK_RIGHT: begin
            walk_left <= 0;
            walk_right <= 1;
            aaah <= 0;
            digging <= 0;
        end
        FALLING: begin
            walk_left <= 0;
            walk_right <= 0;
            aaah <= 1;
            digging <= 0;
        end
        DIGGING: begin
            walk_left <= 0;
            walk_right <= 0;
            aaah <= 0;
            digging <= 1;
        end
        SPLATTERED: begin
            walk_left <= 0;
            walk_right <= 0;
            aaah <= 0;
            digging <= 0;
        end
        default: begin
            walk_left <= 0;
            walk_right <= 0;
            aaah <= 0;
            digging <= 0;
        end
    endcase
end

reg [5:0] fall_timer;

// Fix: Add a variable to store the previous direction
reg prev_direction;

// Fix: Update the previous direction when the state changes
always @(posedge clk) begin
    if (current_state == WALK_LEFT) begin
        prev_direction <= 0;
    end else if (current_state == WALK_RIGHT) begin
        prev_direction <= 1;
    end
end

// Fix: Use the previous direction when the Lemming is falling
always @(*) begin
    case (current_state)
        FALLING: begin
            if (ground) begin
                if (fall_timer > 20) begin
                    next_state = SPLATTERED;
                end else begin
                    if (prev_direction == 0) begin
                        next_state = WALK_LEFT;
                    end else begin
                        next_state = WALK_RIGHT;
                    end
                end
            end else begin
                next_state = FALLING;
            end
        end
        // ...
    endcase
end

// Fix: Handle the case where the Lemming is digging and the ground disappears
always @(*) begin
    case (current_state)
        DIGGING: begin
            if (!ground) begin
                next_state = FALLING;
            end else if (!dig) begin
                next_state = WALK_LEFT;
            end else begin
                next_state = DIGGING;
            end
        end
        // ...
    endcase
end

// Fix: Handle the case where the Lemming is falling and the ground reappears
always @(*) begin
    case (current_state)
        FALLING: begin
            if (ground) begin
                if (fall_timer > 20) begin
                    next_state = SPLATTERED;
                end else begin
                    if (prev_direction == 0) begin
                        next_state = WALK_LEFT;
                    end else begin
                        next_state = WALK_RIGHT;
                    end
                end
            end else begin
                next_state = FALLING;
            end
        end
        // ...
    endcase
end

endmodule