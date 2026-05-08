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
        state <= `WALK_LEFT; 
        // Reset the output signals
        walk_left <= 1'b1; 
        walk_right <= 1'b0; 
        aaah <= 1'b0; 
        digging <= 1'b0; 
    end else begin
        // Update the state
        state <= next_state;
        // Update the output signals
        walk_left <= walk_left_next; 
        walk_right <= walk_right_next; 
        aaah <= aaah_next; 
        digging <= digging_next; 
    end
end

// Define the next state logic
always @(*) begin
    // Fix 2: Corrected state transitions
    case (state)
        `WALK_LEFT: begin
            // Set walk left signal high
            walk_left_next = 1'b1; 
            walk_right_next = 1'b0; 
            aaah_next = 1'b0; 
            digging_next = 1'b0; 
            if (bump_left) begin
                // Switch direction to walk right
                next_state = `WALK_RIGHT; 
            end else if (bump_right) begin
                // Stay in walk left state
                next_state = `WALK_LEFT; 
            end else if (!ground) begin
                // Fall
                next_state = `FALLING; 
            end else if (dig) begin
                // Start digging
                next_state = `DIGGING; 
            end else begin
                // Stay in walk left state
                next_state = `WALK_LEFT; 
            end
        end
        `WALK_RIGHT: begin
            // Set walk right signal high
            walk_left_next = 1'b0; 
            walk_right_next = 1'b1; 
            aaah_next = 1'b0; 
            digging_next = 1'b0; 
            if (bump_right) begin
                // Switch direction to walk left
                next_state = `WALK_LEFT; 
            end else if (bump_left) begin
                // Stay in walk right state
                next_state = `WALK_RIGHT; 
            end else if (!ground) begin
                // Fall
                next_state = `FALLING; 
            end else if (dig) begin
                // Start digging
                next_state = `DIGGING; 
            end else begin
                // Stay in walk right state
                next_state = `WALK_RIGHT; 
            end
        end
        `FALLING: begin
            // Set fall signal high
            walk_left_next = 1'b0; 
            walk_right_next = 1'b0; 
            aaah_next = 1'b1; 
            digging_next = 1'b0; 
            if (ground) begin
                // Resume walking in same direction
                if (state == `WALK_LEFT) begin
                    next_state = `WALK_LEFT; 
                end else begin
                    next_state = `WALK_RIGHT; 
                end
            end else begin
                // Stay in falling state
                next_state = `FALLING; 
            end
        end
        `DIGGING: begin
            // Set digging signal high
            walk_left_next = 1'b0; 
            walk_right_next = 1'b0; 
            aaah_next = 1'b0; 
            digging_next = 1'b1; 
            if (!ground) begin
                // Fall
                next_state = `FALLING; 
            end else begin
                // Stay in digging state
                next_state = `DIGGING; 
            end
        end
        default: begin
            // Default to walk left state
            next_state = `WALK_LEFT; 
        end
    endcase
end

endmodule