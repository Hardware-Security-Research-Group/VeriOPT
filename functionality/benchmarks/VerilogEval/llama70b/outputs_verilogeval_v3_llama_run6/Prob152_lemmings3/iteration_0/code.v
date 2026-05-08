// Step 1: Define the states of the finite state machine
// Define the states as enumeration values
`define WALK_LEFT 2'd0
`define WALK_RIGHT 2'd1
`define FALLING 2'd2
`define DIGGING 2'd3

// Step 2-10: Implement the module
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

// Step 3: Implement the walking logic
reg [1:0] state; // current state
reg [1:0] next_state; // next state

// Step 4: Implement the state machine
always @(posedge clk or posedge areset) begin
    // Step 7: Add the asynchronous reset
    if (areset) begin
        state <= `WALK_LEFT; // reset to walk left
    end else begin
        state <= next_state;
    end
end

// Step 5: Implement the state transitions
always @(*) begin
    // Step 6: Implement the Moore machine
    case (state)
        `WALK_LEFT: begin
            // Step 3: Implement the walking logic
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            if (bump_left) begin
                next_state <= `WALK_RIGHT; // switch direction
            end else if (bump_right) begin
                next_state <= `WALK_LEFT; // do nothing
            end else if (!ground) begin
                next_state <= `FALLING; // fall
            end else if (dig) begin
                next_state <= `DIGGING; // start digging
            end else begin
                next_state <= `WALK_LEFT; // stay in same state
            end
        end
        `WALK_RIGHT: begin
            walk_left <= 1'b0;
            walk_right <= 1'b1;
            if (bump_right) begin
                next_state <= `WALK_LEFT; // switch direction
            end else if (bump_left) begin
                next_state <= `WALK_RIGHT; // do nothing
            end else if (!ground) begin
                next_state <= `FALLING; // fall
            end else if (dig) begin
                next_state <= `DIGGING; // start digging
            end else begin
                next_state <= `WALK_RIGHT; // stay in same state
            end
        end
        `FALLING: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b1; // fall
            if (ground) begin
                // resume walking in same direction
                if (state == `WALK_LEFT) begin
                    next_state <= `WALK_LEFT;
                end else begin
                    next_state <= `WALK_RIGHT;
                end
            end else begin
                next_state <= `FALLING; // stay in falling state
            end
        end
        `DIGGING: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            digging <= 1'b1; // dig
            if (!ground) begin
                next_state <= `FALLING; // fall
            end else begin
                next_state <= `DIGGING; // stay in digging state
            end
        end
        default: begin
            next_state <= `WALK_LEFT; // default to walk left
        end
    endcase
end

// Step 8: Define the input and output ports
// already defined in the module declaration

// Step 9: Implement the sequential logic
// already implemented in the always blocks

// Step 10: Test the module
// will be tested in a separate testbench

endmodule