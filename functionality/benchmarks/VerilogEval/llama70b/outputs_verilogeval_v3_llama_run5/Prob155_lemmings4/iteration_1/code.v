// Step 1: Define the states of the finite state machine
`define WALK_LEFT 4'd0
`define WALK_RIGHT 4'd1
`define FALLING 4'd2
`define DIGGING 4'd3
`define SPLATTERED 4'd4

// Step 2-8: Implement the TopModule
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

// Step 3: Define the state register
reg [3:0] state;
reg [3:0] next_state;

// Step 4: Define the counter for falling
reg [5:0] fall_counter;
reg [5:0] next_fall_counter;

// Step 5: Implement the state transitions
always @(*) begin
    // Step 5.1: Reset state
    if (areset) begin
        next_state = `WALK_LEFT;
        next_fall_counter = 6'd0;
    end else begin
        case (state)
            `WALK_LEFT: begin
                // Step 5.1.1: Bump left
                if (bump_left && !bump_right) begin
                    next_state = `WALK_RIGHT; // Fix: Corrected state transition
                end
                // Step 5.1.2: Bump right
                else if (bump_right && !bump_left) begin
                    next_state = `WALK_LEFT; // Fix: Corrected state transition
                end
                // Step 5.1.3: Bump both
                else if (bump_left && bump_right) begin
                    next_state = `WALK_RIGHT; // Fix: Corrected state transition
                end
                // Step 5.1.4: Dig
                else if (dig && ground) begin
                    next_state = `DIGGING; // Fix: Added check for ground signal
                end
                // Step 5.1.5: No ground
                else if (!ground) begin
                    next_state = `FALLING;
                end
                // Step 5.1.6: Stay in walk left
                else begin
                    next_state = `WALK_LEFT;
                end
            end
            `WALK_RIGHT: begin
                // Step 5.2.1: Bump left
                if (bump_left && !bump_right) begin
                    next_state = `WALK_LEFT; // Fix: Corrected state transition
                end
                // Step 5.2.2: Bump right
                else if (bump_right && !bump_left) begin
                    next_state = `WALK_LEFT; // Fix: Corrected state transition
                end
                // Step 5.2.3: Bump both
                else if (bump_left && bump_right) begin
                    next_state = `WALK_LEFT; // Fix: Corrected state transition
                end
                // Step 5.2.4: Dig
                else if (dig && ground) begin
                    next_state = `DIGGING; // Fix: Added check for ground signal
                end
                // Step 5.2.5: No ground
                else if (!ground) begin
                    next_state = `FALLING;
                end
                // Step 5.2.6: Stay in walk right
                else begin
                    next_state = `WALK_RIGHT;
                end
            end
            `FALLING: begin
                // Step 5.3.1: Ground appears
                if (ground) begin
                    // Step 5.3.1.1: Check fall counter
                    if (fall_counter > 6'd20) begin
                        next_state = `SPLATTERED;
                    end else begin
                        // Step 5.3.1.2: Restore previous state
                        if (state == `FALLING) begin
                            next_state = `WALK_LEFT; // Fix: Corrected state transition
                        end else begin
                            next_state = `WALK_RIGHT; // Fix: Corrected state transition
                        end
                    end
                end
                // Step 5.3.2: Stay in falling
                else begin
                    next_state = `FALLING;
                    next_fall_counter = fall_counter + 1;
                end
            end
            `DIGGING: begin
                // Step 5.4.1: No ground
                if (!ground) begin
                    next_state = `FALLING;
                end
                // Step 5.4.2: Stay in digging
                else begin
                    next_state = `DIGGING;
                end
            end
            `SPLATTERED: begin
                // Step 5.5: Stay in splattered
                next_state = `SPLATTERED;
            end
        endcase
        // Step 6: Update fall counter
        if (state == `FALLING) begin
            next_fall_counter = fall_counter + 1;
        end else begin
            next_fall_counter = 6'd0;
        end
    end
end

// Step 7: Update state and fall counter
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= `WALK_LEFT;
        fall_counter <= 6'd0;
    end else begin
        state <= next_state;
        fall_counter <= next_fall_counter;
    end
end

// Step 8: Implement output logic
always @(*) begin
    // Step 8.1: Walk left
    if (state == `WALK_LEFT) begin
        walk_left = 1'b1;
        walk_right = 1'b0;
        aaah = 1'b0;
        digging = 1'b0;
    end
    // Step 8.2: Walk right
    else if (state == `WALK_RIGHT) begin
        walk_left = 1'b0;
        walk_right = 1'b1;
        aaah = 1'b0;
        digging = 1'b0;
    end
    // Step 8.3: Falling
    else if (state == `FALLING) begin
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b1;
        digging = 1'b0;
    end
    // Step 8.4: Digging
    else if (state == `DIGGING) begin
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;
        digging = 1'b1;
    end
    // Step 8.5: Splattered
    else if (state == `SPLATTERED) begin
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;
        digging = 1'b0;
    end
end

endmodule