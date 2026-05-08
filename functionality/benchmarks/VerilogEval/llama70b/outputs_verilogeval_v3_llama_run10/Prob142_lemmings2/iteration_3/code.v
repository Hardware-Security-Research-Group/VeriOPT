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
reg [1:0] prev_state; // previous state

// Step 3: Initialize the state register
always @(posedge clk or posedge areset)
begin
    if (areset)
    begin
        state <= WALK_LEFT; // initialize to walking left
        prev_state <= WALK_LEFT; // initialize previous state to walking left
    end
    else
        state <= next_state;
end

// Step 4: Implement the state transition logic
// Fix: Handle the case where both bump_left and bump_right are asserted at the same time
// Fix: Store previous state when falling
always @(*)
begin
    case (state)
        WALK_LEFT:
        begin
            // Fix: Handle both bumps at the same time
            if (bump_left && bump_right)
                next_state <= WALK_RIGHT; // switch to walking right
            else if (bump_left)
                next_state <= WALK_RIGHT; // switch to walking right
            else if (bump_right)
                next_state <= WALK_LEFT; // stay walking left
            else if (~ground)
            begin
                next_state <= FALLING; // start falling
                prev_state <= WALK_LEFT; // store previous state
            end
            else
                next_state <= WALK_LEFT; // stay walking left
        end
        WALK_RIGHT:
        begin
            // Fix: Handle both bumps at the same time
            if (bump_left && bump_right)
                next_state <= WALK_LEFT; // switch to walking left
            else if (bump_right)
                next_state <= WALK_LEFT; // switch to walking left
            else if (bump_left)
                next_state <= WALK_RIGHT; // stay walking right
            else if (~ground)
            begin
                next_state <= FALLING; // start falling
                prev_state <= WALK_RIGHT; // store previous state
            end
            else
                next_state <= WALK_RIGHT; // stay walking right
        end
        FALLING:
        begin
            if (ground)
            begin
                if (prev_state == WALK_LEFT)
                    next_state <= WALK_LEFT; // resume walking left
                else if (prev_state == WALK_RIGHT)
                    next_state <= WALK_RIGHT; // resume walking right
            end
            else
                next_state <= FALLING; // stay falling
        end
        default:
            next_state <= WALK_LEFT;
    endcase
end

// Step 5: Implement the output logic
// Fix: Output logic should be based on the current state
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

// Fix: Add a reset delay to prevent the state machine from transitioning too quickly after reset
reg [2:0] reset_delay;
always @(posedge clk)
begin
    if (areset)
        reset_delay <= 3'b111; // reset delay
    else if (reset_delay != 3'b000)
        reset_delay <= reset_delay - 1'b1;
end

// Fix: Use the reset delay to synchronize the state machine
always @(posedge clk)
begin
    if (reset_delay == 3'b000)
        state <= next_state;
end

endmodule