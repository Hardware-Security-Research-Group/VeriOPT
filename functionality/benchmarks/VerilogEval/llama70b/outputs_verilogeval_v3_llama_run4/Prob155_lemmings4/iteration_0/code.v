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
reg [5:0] fall_counter;

// Step 4: Implement the state machine
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 4a: Reset the state machine to the walking left state
        state <= WALK_LEFT;
        fall_counter <= 6'd0;
    end else begin
        // Step 4b: Implement the state transitions
        case (state)
            WALK_LEFT: begin
                // Step 4b1: Transition from walking left to walking right if bumped on the left
                if (bump_left) begin
                    state <= WALK_RIGHT;
                end 
                // Step 4b2: Transition from walking left to falling if no ground
                else if (!ground) begin
                    state <= FALLING;
                end 
                // Step 4b3: Transition from walking left to digging if dig signal is high
                else if (dig) begin
                    state <= DIGGING;
                end
            end
            WALK_RIGHT: begin
                // Step 4b4: Transition from walking right to walking left if bumped on the right
                if (bump_right) begin
                    state <= WALK_LEFT;
                end 
                // Step 4b5: Transition from walking right to falling if no ground
                else if (!ground) begin
                    state <= FALLING;
                end 
                // Step 4b6: Transition from walking right to digging if dig signal is high
                else if (dig) begin
                    state <= DIGGING;
                end
            end
            FALLING: begin
                // Step 4b7: Transition from falling to splattered if fallen for more than 20 clock cycles and ground appears
                if (ground && fall_counter > 20) begin
                    state <= SPLATTERED;
                end 
                // Step 4b8: Transition from falling to walking left if ground appears and not splattered
                else if (ground) begin
                    state <= WALK_LEFT;
                end
            end
            DIGGING: begin
                // Step 4b9: Transition from digging to falling if no ground
                if (!ground) begin
                    state <= FALLING;
                end
            end
            SPLATTERED: begin
                // Step 4b10: Stay in the splattered state forever
            end
        endcase
    end
end

// Step 5: Implement the output logic
always @(*) begin
    case (state)
        WALK_LEFT: begin
            // Step 5a: Set walk_left to 1 and walk_right to 0 when walking left
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        WALK_RIGHT: begin
            // Step 5b: Set walk_left to 0 and walk_right to 1 when walking right
            walk_left <= 1'b0;
            walk_right <= 1'b1;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        FALLING: begin
            // Step 5c: Set aaah to 1 when falling
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b1;
            digging <= 1'b0;
        end
        DIGGING: begin
            // Step 5d: Set digging to 1 when digging
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b1;
        end
        SPLATTERED: begin
            // Step 5e: Set all outputs to 0 when splattered
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
    endcase
end

// Step 6: Implement the counter for falling
always @(posedge clk) begin
    // Step 6a: Increment the fall counter when falling
    if (state == FALLING) begin
        fall_counter <= fall_counter + 1'b1;
    end 
    // Step 6b: Reset the fall counter when not falling
    else begin
        fall_counter <= 6'd0;
    end
end

endmodule