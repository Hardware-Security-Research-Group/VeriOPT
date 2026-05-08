module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left, // Changed from wire to reg to allow procedural assignment
    output reg walk_right, // Changed from wire to reg to allow procedural assignment
    output reg aaah, // Changed from wire to reg to allow procedural assignment
    output reg digging // Changed from wire to reg to allow procedural assignment
);

// Step 1: Define the states of the Moore state machine
parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;

// Step 2: Determine the state transitions
reg [1:0] current_state;
reg [1:0] next_state;

// Step 3: Implement the state machine
always @(posedge clk or posedge areset) begin
    // Step 5: Handle the asynchronous reset
    if (areset) begin
        current_state <= WALK_LEFT;
        // Initialize output signals to avoid undefined behavior
        walk_left <= 1'b1; // Initialize walk_left to 1
        walk_right <= 1'b0; // Initialize walk_right to 0
        aaah <= 1'b0; // Initialize aaah to 0
        digging <= 1'b0; // Initialize digging to 0
    end else begin
        current_state <= next_state;
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b0;
        end
        WALK_RIGHT: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
            aaah = 1'b0;
            digging = 1'b0;
        end
        FALLING: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b1;
            digging = 1'b0;
        end
        DIGGING: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b1;
        end
    endcase
end

// Step 6: Implement the digging logic
// Step 7: Implement the falling logic
always @(*) begin
    next_state = current_state; // Initialize next_state

    case (current_state)
        WALK_LEFT: begin
            // Step 2: Determine the state transitions
            if (~ground) begin
                next_state = FALLING;
            end else if (dig) begin
                next_state = DIGGING;
            end else if (bump_left) begin
                next_state = WALK_RIGHT;
            end else if (bump_right) begin
                next_state = WALK_LEFT;
            end
        end
        WALK_RIGHT: begin
            // Step 2: Determine the state transitions
            if (~ground) begin
                next_state = FALLING;
            end else if (dig) begin
                next_state = DIGGING;
            end else if (bump_left) begin
                next_state = WALK_LEFT;
            end else if (bump_right) begin
                next_state = WALK_RIGHT;
            end
        end
        FALLING: begin
            // Step 2: Determine the state transitions
            if (ground) begin
                if (current_state == WALK_LEFT) begin
                    next_state = WALK_LEFT;
                end else begin
                    next_state = WALK_RIGHT;
                end
            end
            // Ignore bump_left and bump_right when falling
        end
        DIGGING: begin
            // Step 2: Determine the state transitions
            if (~ground) begin
                next_state = FALLING;
            end else begin
                next_state = DIGGING;
            end
            // Ignore bump_left and bump_right when digging
            // Ignore dig when digging
        end
    endcase
end

endmodule