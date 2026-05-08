// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 4'd0;
parameter WALK_RIGHT = 4'd1;
parameter FALLING = 4'd2;
parameter DIGGING = 4'd3;
parameter SPLATTERED = 4'd4;

// Step 2-7: Implement the state machine
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

// Step 3: Implement the state machine
reg [3:0] state;
reg [3:0] next_state;
reg [5:0] fall_counter; // counter for falling
reg [5:0] dig_counter; // counter for digging
reg prev_ground; // previous value of ground

// Step 4: Handle the digging and falling logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 6: Implement the reset logic
        state <= WALK_LEFT;
        fall_counter <= 0;
        dig_counter <= 0;
        prev_ground <= 1; // initialize prev_ground to 1
    end else begin
        state <= next_state;
        if (state == FALLING) begin
            // increment fall counter
            fall_counter <= fall_counter + 1;
        end else begin
            fall_counter <= 0;
        end
        if (state == DIGGING) begin
            // increment dig counter
            dig_counter <= dig_counter + 1;
        end else begin
            dig_counter <= 0;
        end
        prev_ground <= ground; // update prev_ground
    end
end

// Step 5: Implement the output logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            walk_left = 1;
            walk_right = 0;
            aaah = 0;
            digging = 0;
        end
        WALK_RIGHT: begin
            walk_left = 0;
            walk_right = 1;
            aaah = 0;
            digging = 0;
        end
        FALLING: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 1;
            digging = 0;
        end
        DIGGING: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 0;
            digging = 1;
        end
        SPLATTERED: begin
            walk_left = 0;
            walk_right = 0;
            aaah = 0;
            digging = 0;
        end
    endcase
end

// Step 2: Determine the state transitions
always @(*) begin
    case (state)
        WALK_LEFT: begin
            if (bump_left) begin
                // Fix: handle bump_left correctly
                next_state = WALK_RIGHT;
            end else if (bump_right) begin
                // Fix: handle bump_right correctly
                next_state = WALK_LEFT;
            end else if (~ground && prev_ground) begin
                // Fix: handle ground transition correctly
                next_state = FALLING;
            end else if (dig && ground) begin
                next_state = DIGGING;
            end else begin
                next_state = WALK_LEFT;
            end
        end
        WALK_RIGHT: begin
            if (bump_right) begin
                // Fix: handle bump_right correctly
                next_state = WALK_LEFT;
            end else if (bump_left) begin
                // Fix: handle bump_left correctly
                next_state = WALK_RIGHT;
            end else if (~ground && prev_ground) begin
                // Fix: handle ground transition correctly
                next_state = FALLING;
            end else if (dig && ground) begin
                next_state = DIGGING;
            end else begin
                next_state = WALK_RIGHT;
            end
        end
        FALLING: begin
            if (ground && fall_counter > 20) begin
                // Fix: handle splat condition correctly
                next_state = SPLATTERED;
            end else if (ground) begin
                // Fix: handle ground transition correctly
                if (dig) begin
                    next_state = DIGGING;
                end else begin
                    next_state = WALK_LEFT;
                end
            end else begin
                next_state = FALLING;
            end
        end
        DIGGING: begin
            if (~ground) begin
                // Fix: handle ground transition correctly
                next_state = FALLING;
            end else begin
                next_state = DIGGING;
            end
        end
        SPLATTERED: begin
            next_state = SPLATTERED;
        end
    endcase
end
endmodule