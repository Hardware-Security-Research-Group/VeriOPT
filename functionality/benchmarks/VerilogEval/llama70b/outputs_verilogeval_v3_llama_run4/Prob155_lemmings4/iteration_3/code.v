// Define the module TopModule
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

// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;
parameter SPLATTERED = 2'd4;

// Step 2: Define the register to hold the current state
reg [1:0] state;

// Step 3: Define the counter for falling
// The fall_counter variable is used to keep track of the number of clock cycles the Lemming has been falling.
reg [5:0] fall_counter;

// Step 4: Implement the state machine
// The state machine is used to control the Lemming's behavior based on the input signals.
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state machine to the walking left state and initialize the outputs
        state <= WALK_LEFT;
        fall_counter <= 6'd0;
        walk_left <= 1'b1; // Initialize walk_left to 1
        walk_right <= 1'b0; // Initialize walk_right to 0
        aaah <= 1'b0; // Initialize aaah to 0
        digging <= 1'b0; // Initialize digging to 0
    end else begin
        // Implement the state transitions
        case (state)
            WALK_LEFT: begin
                // Transition from walking left to walking right if bumped on the left
                if (bump_left) begin
                    state <= WALK_RIGHT;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b1; // Update walk_right to 1
                end 
                // Transition from walking left to falling if no ground
                else if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b1; // Update aaah to 1
                end 
                // Transition from walking left to digging if dig signal is high
                else if (dig) begin
                    state <= DIGGING;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b0; // Update aaah to 0
                    digging <= 1'b1; // Update digging to 1
                end
            end
            WALK_RIGHT: begin
                // Transition from walking right to walking left if bumped on the right
                if (bump_right) begin
                    state <= WALK_LEFT;
                    walk_left <= 1'b1; // Update walk_left to 1
                    walk_right <= 1'b0; // Update walk_right to 0
                end 
                // Transition from walking right to falling if no ground
                else if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b1; // Update aaah to 1
                end 
                // Transition from walking right to digging if dig signal is high
                else if (dig) begin
                    state <= DIGGING;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b0; // Update aaah to 0
                    digging <= 1'b1; // Update digging to 1
                end
            end
            FALLING: begin
                // Transition from falling to splattered if fallen for more than 20 clock cycles and then hits the ground
                if (ground && fall_counter > 20) begin
                    state <= SPLATTERED;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b0; // Update aaah to 0
                    digging <= 1'b0; // Update digging to 0
                end 
                // Transition from falling to walking left if hits the ground
                else if (ground) begin
                    state <= WALK_LEFT;
                    walk_left <= 1'b1; // Update walk_left to 1
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b0; // Update aaah to 0
                end
            end
            DIGGING: begin
                // Transition from digging to falling if no ground
                if (!ground) begin
                    state <= FALLING;
                    walk_left <= 1'b0; // Update walk_left to 0
                    walk_right <= 1'b0; // Update walk_right to 0
                    aaah <= 1'b1; // Update aaah to 1
                    digging <= 1'b0; // Update digging to 0
                end
            end
            SPLATTERED: begin
                // Stay in the splattered state forever
                walk_left <= 1'b0; // Update walk_left to 0
                walk_right <= 1'b0; // Update walk_right to 0
                aaah <= 1'b0; // Update aaah to 0
                digging <= 1'b0; // Update digging to 0
            end
            default: begin
                // Handle any unexpected states
                state <= WALK_LEFT;
                walk_left <= 1'b1; // Update walk_left to 1
                walk_right <= 1'b0; // Update walk_right to 0
                aaah <= 1'b0; // Update aaah to 0
                digging <= 1'b0; // Update digging to 0
            end
        endcase
    end
end

// Step 5: Implement the counter for falling
// The fall_counter is used to keep track of the number of clock cycles the Lemming has been falling.
always @(posedge clk) begin
    // Reset the fall counter when not falling
    if (state == FALLING) begin
        fall_counter <= fall_counter + 1'b1; // Increment the fall counter when falling
    end else begin
        fall_counter <= 6'd0; // Reset the fall counter when not falling
    end
end

// Step 6: Verify the output logic
// The output logic is used to update the walk_left, walk_right, aaah, and digging outputs based on the current state.
always @(*) begin
    // Verify that the output logic is correct
    case (state)
        WALK_LEFT: begin
            walk_left <= 1'b1; // Update walk_left to 1
            walk_right <= 1'b0; // Update walk_right to 0
            aaah <= 1'b0; // Update aaah to 0
            digging <= 1'b0; // Update digging to 0
        end
        WALK_RIGHT: begin
            walk_left <= 1'b0; // Update walk_left to 0
            walk_right <= 1'b1; // Update walk_right to 1
            aaah <= 1'b0; // Update aaah to 0
            digging <= 1'b0; // Update digging to 0
        end
        FALLING: begin
            walk_left <= 1'b0; // Update walk_left to 0
            walk_right <= 1'b0; // Update walk_right to 0
            aaah <= 1'b1; // Update aaah to 1
            digging <= 1'b0; // Update digging to 0
        end
        DIGGING: begin
            walk_left <= 1'b0; // Update walk_left to 0
            walk_right <= 1'b0; // Update walk_right to 0
            aaah <= 1'b0; // Update aaah to 0
            digging <= 1'b1; // Update digging to 1
        end
        SPLATTERED: begin
            walk_left <= 1'b0; // Update walk_left to 0
            walk_right <= 1'b0; // Update walk_right to 0
            aaah <= 1'b0; // Update aaah to 0
            digging <= 1'b0; // Update digging to 0
        end
    endcase
end

// Step 7: Verify the timing of the state transitions
// The state transitions are verified to ensure that they are occurring at the correct times.
always @(posedge clk) begin
    // Verify that the state transitions are occurring at the correct times
    case (state)
        WALK_LEFT: begin
            if (bump_left) begin
                // Transition from walking left to walking right if bumped on the left
                state <= WALK_RIGHT;
            end 
            else if (!ground) begin
                // Transition from walking left to falling if no ground
                state <= FALLING;
            end 
            else if (dig) begin
                // Transition from walking left to digging if dig signal is high
                state <= DIGGING;
            end
        end
        WALK_RIGHT: begin
            if (bump_right) begin
                // Transition from walking right to walking left if bumped on the right
                state <= WALK_LEFT;
            end 
            else if (!ground) begin
                // Transition from walking right to falling if no ground
                state <= FALLING;
            end 
            else if (dig) begin
                // Transition from walking right to digging if dig signal is high
                state <= DIGGING;
            end
        end
        FALLING: begin
            if (ground && fall_counter > 20) begin
                // Transition from falling to splattered if fallen for more than 20 clock cycles and then hits the ground
                state <= SPLATTERED;
            end 
            else if (ground) begin
                // Transition from falling to walking left if hits the ground
                state <= WALK_LEFT;
            end
        end
        DIGGING: begin
            if (!ground) begin
                // Transition from digging to falling if no ground
                state <= FALLING;
            end
        end
        SPLATTERED: begin
            // Stay in the splattered state forever
        end
    endcase
end

endmodule