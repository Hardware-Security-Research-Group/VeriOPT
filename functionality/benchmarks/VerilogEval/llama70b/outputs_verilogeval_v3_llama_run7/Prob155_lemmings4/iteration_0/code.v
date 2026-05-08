// **Step 1: Define the states of the finite state machine**
// Define the states as parameters
parameter WALK_LEFT = 2'd0, WALK_RIGHT = 2'd1, FALLING = 2'd2, DIGGING = 2'd3, SPLATTERED = 2'd4;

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

// **Step 2: Determine the state transitions**
// Define the current state and next state as registers
reg [1:0] current_state, next_state;

// **Step 3: Implement the state machine**
// Use a case statement to define the state transitions
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // **Step 4: Handle the asynchronous reset**
        // Reset the state machine to the initial state (walking left)
        current_state <= WALK_LEFT;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        digging <= 1'b0;
    end else begin
        // **Step 5: Implement the output logic**
        // Generate the output signals based on the current state
        case (current_state)
            WALK_LEFT: begin
                // Check for state transitions
                if (bump_left) begin
                    next_state <= WALK_RIGHT;
                end else if (bump_right) begin
                    next_state <= WALK_LEFT;
                end else if (!ground) begin
                    next_state <= FALLING;
                end else if (dig) begin
                    next_state <= DIGGING;
                end else begin
                    next_state <= WALK_LEFT;
                end
            end
            WALK_RIGHT: begin
                // Check for state transitions
                if (bump_right) begin
                    next_state <= WALK_LEFT;
                end else if (bump_left) begin
                    next_state <= WALK_RIGHT;
                end else if (!ground) begin
                    next_state <= FALLING;
                end else if (dig) begin
                    next_state <= DIGGING;
                end else begin
                    next_state <= WALK_RIGHT;
                end
            end
            FALLING: begin
                // Check for state transitions
                if (ground) begin
                    // Check if the Lemming should splatter
                    if (fall_counter > 20) begin
                        next_state <= SPLATTERED;
                    end else begin
                        // Resume walking in the same direction
                        if (previous_direction == WALK_LEFT) begin
                            next_state <= WALK_LEFT;
                        end else begin
                            next_state <= WALK_RIGHT;
                        end
                    end
                end else begin
                    next_state <= FALLING;
                end
            end
            DIGGING: begin
                // Check for state transitions
                if (!ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= DIGGING;
                end
            end
            SPLATTERED: begin
                // Stay in the splattered state forever
                next_state <= SPLATTERED;
            end
        endcase
        // Update the current state and output signals
        current_state <= next_state;
        case (next_state)
            WALK_LEFT: begin
                walk_left <= 1'b1;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
            WALK_RIGHT: begin
                walk_left <= 1'b0;
                walk_right <= 1'b1;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
            FALLING: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b1;
                digging <= 1'b0;
            end
            DIGGING: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b1;
            end
            SPLATTERED: begin
                walk_left <= 1'b0;
                walk_right <= 1'b0;
                aaah <= 1'b0;
                digging <= 1'b0;
            end
        endcase
    end
end

// **Step 6: Implement the counter for splattering**
// Use a counter to keep track of the number of clock cycles the Lemming has been falling
reg [5:0] fall_counter;
always @(posedge clk) begin
    if (current_state == FALLING) begin
        fall_counter <= fall_counter + 1'b1;
    end else begin
        fall_counter <= 6'd0;
    end
end

// **Step 7: Implement the splattering logic**
// Use a register to store the previous direction
reg [1:0] previous_direction;
always @(posedge clk) begin
    if (current_state == FALLING) begin
        previous_direction <= current_state;
    end
end

endmodule