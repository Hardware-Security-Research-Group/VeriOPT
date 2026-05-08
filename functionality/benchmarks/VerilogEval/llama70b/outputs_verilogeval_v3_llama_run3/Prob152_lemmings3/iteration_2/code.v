module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,  // Changed from wire to reg to make it a valid l-value
    output reg walk_right,  // Changed from wire to reg to make it a valid l-value
    output reg aaah,  // Changed from wire to reg to make it a valid l-value
    output reg digging  // Changed from wire to reg to make it a valid l-value
);

// Step 1: Define the states and transitions of the Moore state machine
parameter STATE_WALK_LEFT = 2'd0;
parameter STATE_WALK_RIGHT = 2'd1;
parameter STATE_FALLING = 2'd2;
parameter STATE_DIGGING = 2'd3;

// Step 2: Determine the output signals for each state
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the state transitions
always @(*) begin
    // Initialize next_state to current state
    next_state = state;
    
    // If the Lemming is walking and hits an obstacle, switch directions
    if (state == STATE_WALK_LEFT && bump_right) begin
        next_state = STATE_WALK_RIGHT;
    end else if (state == STATE_WALK_RIGHT && bump_left) begin
        next_state = STATE_WALK_LEFT;
    end else if (state == STATE_WALK_LEFT && bump_left && bump_right) begin
        next_state = STATE_WALK_RIGHT;
    end else if (state == STATE_WALK_RIGHT && bump_left && bump_right) begin
        next_state = STATE_WALK_LEFT;
    end
    
    // If the ground disappears, the Lemming falls
    if (ground == 0) begin
        next_state = STATE_FALLING;
    end
    
    // If the Lemming is walking on ground and told to dig, start digging
    if (state == STATE_WALK_LEFT && dig && ground) begin
        next_state = STATE_DIGGING;
    end else if (state == STATE_WALK_RIGHT && dig && ground) begin
        next_state = STATE_DIGGING;
    end
    
    // If the Lemming is digging and reaches the other side, fall
    if (state == STATE_DIGGING && ground == 0) begin
        next_state = STATE_FALLING;
    end
    
    // If the Lemming is falling and hits ground, resume walking in original direction
    if (state == STATE_FALLING && ground) begin
        if (bump_left == 0 && bump_right == 0) begin
            if (next_state == STATE_WALK_LEFT) begin
                next_state = STATE_WALK_LEFT;
            end else begin
                next_state = STATE_WALK_RIGHT;
            end
        end else if (bump_left == 1 && bump_right == 0) begin
            next_state = STATE_WALK_RIGHT;
        end else if (bump_left == 0 && bump_right == 1) begin
            next_state = STATE_WALK_LEFT;
        end
    end
end

// Step 4: Implement the asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset to walking left state
        state <= STATE_WALK_LEFT;
    end else begin
        // Fix: Update state only when clk is high and areset is low
        if (clk == 1 && areset == 1) begin
            state <= next_state;
        end
    end
end

// Step 5: Implement the output signals
always @(*) begin
    // Initialize output signals to 0
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    
    // Output signals based on current state
    case (state)
        STATE_WALK_LEFT: begin
            walk_left = 1;
        end
        STATE_WALK_RIGHT: begin
            walk_right = 1;
        end
        STATE FALLING: begin
            aaah = 1;
        end
        STATE_DIGGING: begin
            digging = 1;
        end
    endcase
end

// Initial block to initialize state to walking left
initial begin
    state = STATE_WALK_LEFT;
end

endmodule