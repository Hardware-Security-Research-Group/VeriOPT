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

// State encoding
parameter WALK_LEFT = 3'd0;
parameter WALK_RIGHT = 3'd1;
parameter FALLING_LEFT = 3'd2;
parameter FALLING_RIGHT = 3'd3;
parameter DIGGING_LEFT = 3'd4;
parameter DIGGING_RIGHT = 3'd5;
parameter SPLATTERED = 3'd6;

// Register declarations
reg [2:0] state, next_state;
reg [4:0] fall_counter; // Counter for falling duration

// Step 2: State Register and Counter Initialization
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= WALK_LEFT; // Fix: Initialize state to WALK_LEFT on reset
        fall_counter <= 5'd0; // Fix: Initialize fall counter to zero on reset
    end else begin
        state <= next_state; // Update state
        if (state == FALLING_LEFT || state == FALLING_RIGHT) begin
            fall_counter <= fall_counter + 1'b1; // Increment fall counter
        end else begin
            fall_counter <= 5'd0; // Fix: Reset fall counter when not falling
        end
    end
end

// Step 3: State Transition Logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (!ground) begin
                next_state = FALLING_LEFT; // Fix: Transition to FALLING_LEFT if no ground
            end else if (dig) begin
                next_state = DIGGING_LEFT; // Fix: Start digging if dig signal and on ground
            end else if (bump_left) begin
                next_state = WALK_RIGHT; // Bump to the right
            end else begin
                next_state = WALK_LEFT; // Continue walking left
            end
        end
        WALK_RIGHT: begin
            if (!ground) begin
                next_state = FALLING_RIGHT; // Fix: Transition to FALLING_RIGHT if no ground
            end else if (dig) begin
                next_state = DIGGING_RIGHT; // Fix: Start digging if dig signal and on ground
            end else if (bump_right) begin
                next_state = WALK_LEFT; // Bump to the left
            end else begin
                next_state = WALK_RIGHT; // Continue walking right
            end
        end
        FALLING_LEFT: begin
            if (fall_counter >= 5'd20 && ground) begin
                next_state = SPLATTERED; // Fix: Splatter if fall too long and hit ground
            end else if (ground) begin
                next_state = WALK_LEFT; // Resume walking left
            end else begin
                next_state = FALLING_LEFT; // Continue falling
            end
        end
        FALLING_RIGHT: begin
            if (fall_counter >= 5'd20 && ground) begin
                next_state = SPLATTERED; // Fix: Splatter if fall too long and hit ground
            end else if (ground) begin
                next_state = WALK_RIGHT; // Resume walking right
            end else begin
                next_state = FALLING_RIGHT; // Continue falling
            end
        end
        DIGGING_LEFT: begin
            if (!ground) begin
                next_state = FALLING_LEFT; // Fix: Transition to FALLING_LEFT if ground is lost
            end else begin
                next_state = DIGGING_LEFT; // Continue digging
            end
        end
        DIGGING_RIGHT: begin
            if (!ground) begin
                next_state = FALLING_RIGHT; // Fix: Transition to FALLING_RIGHT if ground is lost
            end else begin
                next_state = DIGGING_RIGHT; // Continue digging
            end
        end
        SPLATTERED: begin
            next_state = SPLATTERED; // Remain splattered
        end
    endcase
end

// Step 4: Output Logic
always @(*) begin
    // Fix: Ensure outputs are reset correctly
    walk_left = 1'b0;
    walk_right = 1'b0;
    aaah = 1'b0;
    digging = 1'b0;

    case (state)
        WALK_LEFT: walk_left = 1'b1;
        WALK_RIGHT: walk_right = 1'b1;
        FALLING_LEFT, FALLING_RIGHT: aaah = 1'b1;
        DIGGING_LEFT, DIGGING_RIGHT: digging = 1'b1;
        SPLATTERED: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b0;
        end
    endcase
end

endmodule