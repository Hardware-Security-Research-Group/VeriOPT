// Define the states of the finite state machine
`define WALK_LEFT 2'd0
`define WALK_RIGHT 2'd1
`define FALLING 2'd2
`define DIGGING 2'd3

// Implement the module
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

// Define the state register
reg [1:0] state; // current state
reg [1:0] next_state; // next state
reg walk_left_next; // next walk left signal
reg walk_right_next; // next walk right signal
reg aaah_next; // next aaah signal
reg digging_next; // next digging signal

// Implement the state machine
always @(posedge clk) begin
    // Fix 1: Synchronous reset implementation
    if (areset) begin
        // Reset the state to walk left
        state <= `WALK_LEFT; // Reset the state to walk left
        // Reset the output signals
        walk_left <= 1'b1; // Reset walk left signal
        walk_right <= 1'b0; // Reset walk right signal
        aaah <= 1'b0; // Reset aaah signal
        digging <= 1'b0; // Reset digging signal
    end else begin
        // Update the state
        state <= next_state; // Update state
        // Update the output signals
        walk_left <= walk_left_next; // Update walk left signal
        walk_right <= walk_right_next; // Update walk right signal
        aaah <= aaah_next; // Update aaah signal
        digging <= digging_next; // Update digging signal
    end
end

// Define the next state logic
always @(*) begin
    // Fix 2: Corrected state transitions
    case (state)
        `WALK_LEFT: begin
            // Set walk left signal high
            walk_left_next = 1'b1; // Set walk left signal high
            walk_right_next = 1'b0; // Set walk right signal low
            aaah_next = 1'b0; // Set aaah signal low
            digging_next = 1'b0; // Set digging signal low
            if (bump_left) begin
                // Switch direction to walk right
                next_state = `WALK_RIGHT; // Switch to walk right state
            end else if (bump_right) begin
                // Stay in walk left state
                next_state = `WALK_LEFT; // Stay in walk left state
            end else if (!ground) begin
                // Fall
                next_state = `FALLING; // Switch to falling state
            end else if (dig && ground) begin
                // Start digging
                next_state = `DIGGING; // Switch to digging state
            end else begin
                // Stay in walk left state
                next_state = `WALK_LEFT; // Stay in walk left state
            end
        end
        `WALK_RIGHT: begin
            // Set walk right signal high
            walk_left_next = 1'b0; // Set walk left signal low
            walk_right_next = 1'b1; // Set walk right signal high
            aaah_next = 1'b0; // Set aaah signal low
            digging_next = 1'b0; // Set digging signal low
            if (bump_right) begin
                // Switch direction to walk left
                next_state = `WALK_LEFT; // Switch to walk left state
            end else if (bump_left) begin
                // Stay in walk right state
                next_state = `WALK_RIGHT; // Stay in walk right state
            end else if (!ground) begin
                // Fall
                next_state = `FALLING; // Switch to falling state
            end else if (dig && ground) begin
                // Start digging
                next_state = `DIGGING; // Switch to digging state
            end else begin
                // Stay in walk right state
                next_state = `WALK_RIGHT; // Stay in walk right state
            end
        end
        `FALLING: begin
            // Set fall signal high
            walk_left_next = 1'b0; // Set walk left signal low
            walk_right_next = 1'b0; // Set walk right signal low
            aaah_next = 1'b1; // Set aaah signal high
            digging_next = 1'b0; // Set digging signal low
            if (ground) begin
                // Resume walking in same direction
                if (state == `WALK_LEFT) begin
                    next_state = `WALK_LEFT; // Resume walking left
                end else begin
                    next_state = `WALK_RIGHT; // Resume walking right
                end
            end else begin
                // Stay in falling state
                next_state = `FALLING; // Stay in falling state
            end
        end
        `DIGGING: begin
            // Set digging signal high
            walk_left_next = 1'b0; // Set walk left signal low
            walk_right_next = 1'b0; // Set walk right signal low
            aaah_next = 1'b0; // Set aaah signal low
            digging_next = 1'b1; // Set digging signal high
            if (!ground) begin
                // Fall
                next_state = `FALLING; // Switch to falling state
            end else begin
                // Stay in digging state
                next_state = `DIGGING; // Stay in digging state
            end
        end
        default: begin
            // Default to walk left state
            next_state = `WALK_LEFT; // Default to walk left state
        end
    endcase
end

endmodule