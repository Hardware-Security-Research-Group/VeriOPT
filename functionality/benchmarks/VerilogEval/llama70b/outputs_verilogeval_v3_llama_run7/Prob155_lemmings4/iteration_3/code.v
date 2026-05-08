// Define the module TopModule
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

    // Define the states
    parameter WALK_LEFT = 2'd0, WALK_RIGHT = 2'd1, FALLING = 2'd2, DIGGING = 2'd3, SPLATTERED = 2'd4;

    // Define the current state and next state
    reg [1:0] current_state, next_state;

    // Define the output signals
    reg walk_left_reg, walk_right_reg, aaah_reg, digging_reg;

    // Define a counter to count the number of clock cycles the Lemming has been falling
    reg [5:0] fall_counter;

    // Define a flag to indicate if the Lemming has splattered
    reg splattered;

    // Define a flag to store the previous direction of the Lemming
    reg [1:0] previous_direction;

    // State transition logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset the state machine to the initial state (walking left)
            current_state <= WALK_LEFT;
            walk_left_reg <= 1'b1;
            walk_right_reg <= 1'b0;
            aaah_reg <= 1'b0;
            digging_reg <= 1'b0;
            fall_counter <= 6'd0;
            splattered <= 1'b0;
            previous_direction <= WALK_LEFT;
        end else begin
            // Check for state transitions
            case (current_state)
                WALK_LEFT: begin
                    // Check for bumps and dig signal
                    if (bump_left) begin
                        // Switch direction to walk right
                        next_state <= WALK_RIGHT;
                    end else if (bump_right) begin
                        // Stay in the same direction (walk left)
                        next_state <= WALK_LEFT;
                    end else if (!ground) begin
                        // Start falling
                        next_state <= FALLING;
                        // Store the previous direction
                        previous_direction <= WALK_LEFT;
                    end else if (dig) begin
                        // Start digging
                        next_state <= DIGGING;
                    end else begin
                        // Stay in the same state (walk left)
                        next_state <= WALK_LEFT;
                    end
                end
                WALK_RIGHT: begin
                    // Check for bumps and dig signal
                    if (bump_right) begin
                        // Switch direction to walk left
                        next_state <= WALK_LEFT;
                    end else if (bump_left) begin
                        // Stay in the same direction (walk right)
                        next_state <= WALK_RIGHT;
                    end else if (!ground) begin
                        // Start falling
                        next_state <= FALLING;
                        // Store the previous direction
                        previous_direction <= WALK_RIGHT;
                    end else if (dig) begin
                        // Start digging
                        next_state <= DIGGING;
                    end else begin
                        // Stay in the same state (walk right)
                        next_state <= WALK_RIGHT;
                    end
                end
                FALLING: begin
                    // Check if the Lemming has hit the ground
                    if (ground) begin
                        // Check if the Lemming has splattered
                        if (fall_counter > 20) begin
                            // Set the splattered flag
                            splattered <= 1'b1;
                            // Stay in the splattered state
                            next_state <= SPLATTERED;
                        end else begin
                            // Resume walking in the previous direction
                            if (previous_direction == WALK_LEFT) begin
                                next_state <= WALK_LEFT;
                            end else begin
                                next_state <= WALK_RIGHT;
                            end
                        end
                    end else begin
                        // Continue falling
                        next_state <= FALLING;
                    end
                end
                DIGGING: begin
                    // Check if the Lemming has reached the other side
                    if (!ground) begin
                        // Start falling
                        next_state <= FALLING;
                    end else begin
                        // Continue digging
                        next_state <= DIGGING;
                    end
                end
                SPLATTERED: begin
                    // Stay in the splattered state
                    next_state <= SPLATTERED;
                end
            endcase
            // Update the current state
            current_state <= next_state;
            // Update the output signals
            case (next_state)
                WALK_LEFT: begin
                    walk_left_reg <= 1'b1;
                    walk_right_reg <= 1'b0;
                    aaah_reg <= 1'b0;
                    digging_reg <= 1'b0;
                end
                WALK_RIGHT: begin
                    walk_left_reg <= 1'b0;
                    walk_right_reg <= 1'b1;
                    aaah_reg <= 1'b0;
                    digging_reg <= 1'b0;
                end
                FALLING: begin
                    walk_left_reg <= 1'b0;
                    walk_right_reg <= 1'b0;
                    aaah_reg <= 1'b1;
                    digging_reg <= 1'b0;
                end
                DIGGING: begin
                    walk_left_reg <= 1'b0;
                    walk_right_reg <= 1'b0;
                    aaah_reg <= 1'b0;
                    digging_reg <= 1'b1;
                end
                SPLATTERED: begin
                    walk_left_reg <= 1'b0;
                    walk_right_reg <= 1'b0;
                    aaah_reg <= 1'b0;
                    digging_reg <= 1'b0;
                end
            endcase
            // Update the fall counter
            if (current_state == FALLING) begin
                fall_counter <= fall_counter + 1'b1;
            end else begin
                fall_counter <= 6'd0;
            end
        end
    end

    // Output assignments
    assign walk_left = walk_left_reg & ~splattered;
    assign walk_right = walk_right_reg & ~splattered;
    assign aaah = aaah_reg & ~splattered;
    assign digging = digging_reg & ~splattered;

    // Fix: Added a check to prevent the Lemming from digging when it is falling or splattered
    always @(posedge clk) begin
        if (current_state == FALLING || splattered) begin
            digging_reg <= 1'b0;
        end
    end

    // Fix: Added a check to prevent the Lemming from walking when it is splattered
    always @(posedge clk) begin
        if (splattered) begin
            walk_left_reg <= 1'b0;
            walk_right_reg <= 1'b0;
        end
    end

    // Fix: Added a check to prevent the Lemming from digging when it is not on the ground
    always @(posedge clk) begin
        if (!ground) begin
            digging_reg <= 1'b0;
        end
    end

    // Fix: Added a check to prevent the Lemming from walking when it is not on the ground
    always @(posedge clk) begin
        if (!ground) begin
            walk_left_reg <= 1'b0;
            walk_right_reg <= 1'b0;
        end
    end

    // Fix: Reset the fall counter when the Lemming hits the ground
    always @(posedge clk) begin
        if (ground) begin
            fall_counter <= 6'd0;
        end
    end

    // Fix: Prevent the Lemming from digging when it is not in the WALK_LEFT or WALK_RIGHT state
    always @(posedge clk) begin
        if (current_state != WALK_LEFT && current_state != WALK_RIGHT) begin
            digging_reg <= 1'b0;
        end
    end

    // Fix: Prevent the Lemming from walking when it is in the FALLING or DIGGING state
    always @(posedge clk) begin
        if (current_state == FALLING || current_state == DIGGING) begin
            walk_left_reg <= 1'b0;
            walk_right_reg <= 1'b0;
        end
    end

    // Fix: Prevent the Lemming from digging when it is in the SPLATTERED state
    always @(posedge clk) begin
        if (splattered) begin
            digging_reg <= 1'b0;
        end
    end

    // Fix: Correctly handle the case when the Lemming is digging and hits the ground
    always @(posedge clk) begin
        if (current_state == DIGGING && ground) begin
            // Continue digging
            next_state <= DIGGING;
        end
    end

    // Fix: Correctly handle the case when the Lemming is falling and hits the ground
    always @(posedge clk) begin
        if (current_state == FALLING && ground) begin
            // Check if the Lemming has splattered
            if (fall_counter > 20) begin
                // Set the splattered flag
                splattered <= 1'b1;
                // Stay in the splattered state
                next_state <= SPLATTERED;
            end else begin
                // Resume walking in the previous direction
                if (previous_direction == WALK_LEFT) begin
                    next_state <= WALK_LEFT;
                end else begin
                    next_state <= WALK_RIGHT;
                end
            end
        end
    end

endmodule