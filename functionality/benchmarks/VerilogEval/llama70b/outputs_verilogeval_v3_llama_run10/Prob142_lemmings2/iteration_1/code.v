module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// Step 1: Define the states and state transitions
// We define three states: walking left, walking right, and falling
parameter WALK_LEFT = 2'b00;
parameter WALK_RIGHT = 2'b01;
parameter FALLING = 2'b10;

// Step 2: Declare the state register and its initialization
reg [1:0] state; // current state
reg [1:0] next_state; // next state

// Step 3: Initialize the state register
always @(posedge clk or posedge areset)
begin
    if (areset)
        state <= WALK_LEFT; // initialize to walking left
    else
        state <= next_state;
end

// Step 4: Implement the state transition logic
// Fix: Handle the case where both bump_left and bump_right are asserted at the same time
always @(*)
begin
    case (state)
        WALK_LEFT:
        begin
            if (bump_left && bump_right) // Fix: Handle both bumps at the same time
                next_state <= WALK_RIGHT; // switch to walking right
            else if (bump_left)
                next_state <= WALK_RIGHT; // switch to walking right
            else if (~ground)
                next_state <= FALLING; // start falling
            else
                next_state <= WALK_LEFT; // stay walking left
        end
        WALK_RIGHT:
        begin
            if (bump_left && bump_right) // Fix: Handle both bumps at the same time
                next_state <= WALK_LEFT; // switch to walking left
            else if (bump_right)
                next_state <= WALK_LEFT; // switch to walking left
            else if (~ground)
                next_state <= FALLING; // start falling
            else
                next_state <= WALK_RIGHT; // stay walking right
        end
        FALLING:
        begin
            if (ground)
                next_state <= WALK_LEFT; // resume walking left
            else
                next_state <= FALLING; // stay falling
        end
        default:
            next_state <= WALK_LEFT;
    endcase
end

// Step 5: Implement the output logic
always @(posedge clk)
begin
    case (state)
        WALK_LEFT:
        begin
            walk_left <= 1'b1; // output walk left
            walk_right <= 1'b0;
            aaah <= 1'b0;
        end
        WALK_RIGHT:
        begin
            walk_left <= 1'b0;
            walk_right <= 1'b1; // output walk right
            aaah <= 1'b0;
        end
        FALLING:
        begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b1; // output aaah
        end
        default:
        begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
        end
    endcase
end

// Step 6: Add a reset delay to synchronize the state machine
// Fix: Add a reset delay to prevent the state machine from transitioning too quickly after reset
reg [2:0] reset_delay;
always @(posedge clk)
begin
    if (areset)
        reset_delay <= 3'b111; // reset delay
    else if (reset_delay != 3'b000)
        reset_delay <= reset_delay - 1'b1;
end

// Use the reset delay to synchronize the state machine
always @(posedge clk)
begin
    if (reset_delay == 3'b000)
        state <= next_state;
end

endmodule