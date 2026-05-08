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

// Define state parameters
parameter WALK_LEFT = 3'b000;
parameter WALK_RIGHT = 3'b001;
parameter FALL_LEFT = 3'b010;
parameter FALL_RIGHT = 3'b011;
parameter DIG_LEFT = 3'b100;
parameter DIG_RIGHT = 3'b101;

// State register
reg [2:0] state, next_state;

// Implementation Step 1: Define the State Machine
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // On areset, set the state to WALK_LEFT
        state <= WALK_LEFT;
    end else begin
        state <= next_state;
    end
end

// Implementation Step 2: State Transition Logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (!ground)
                next_state = FALL_LEFT;  // Falling takes precedence
            else if (dig)
                next_state = DIG_LEFT;   // Digging takes next precedence
            else if (bump_left)
                next_state = WALK_RIGHT; // Change direction if bumped
            else
                next_state = WALK_LEFT;  // Continue walking left
        end
        
        WALK_RIGHT: begin
            if (!ground)
                next_state = FALL_RIGHT; // Falling takes precedence
            else if (dig)
                next_state = DIG_RIGHT;  // Digging takes next precedence
            else if (bump_right)
                next_state = WALK_LEFT;  // Change direction if bumped
            else
                next_state = WALK_RIGHT; // Continue walking right
        end
        
        FALL_LEFT: begin
            if (ground)
                next_state = WALK_LEFT;  // Resume walking left when ground returns
            else
                next_state = FALL_LEFT;  // Continue falling
        end
        
        FALL_RIGHT: begin
            if (ground)
                next_state = WALK_RIGHT; // Resume walking right when ground returns
            else
                next_state = FALL_RIGHT; // Continue falling
        end

        DIG_LEFT: begin
            if (!ground)
                next_state = FALL_LEFT;  // Start falling when ground is lost
            else
                next_state = DIG_LEFT;   // Continue digging
        end
        
        DIG_RIGHT: begin
            if (!ground)
                next_state = FALL_RIGHT; // Start falling when ground is lost
            else
                next_state = DIG_RIGHT;  // Continue digging
        end
        
        default: next_state = WALK_LEFT; // Default state
    endcase
end

// Implementation Step 3: Output Logic
always @(*) begin
    // Default all outputs to 0
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    
    // Set outputs based on current state
    case (state)
        WALK_LEFT: walk_left = 1;
        WALK_RIGHT: walk_right = 1;
        FALL_LEFT, FALL_RIGHT: aaah = 1;
        DIG_LEFT, DIG_RIGHT: digging = 1;
    endcase
end

endmodule