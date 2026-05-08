// Define the states of the finite state machine
// Step 1: Define the states of the finite state machine
parameter WL = 4'd0; // Walking left
parameter WR = 4'd1; // Walking right
parameter F = 4'd2; // Falling
parameter D = 4'd3; // Digging
parameter S = 4'd4; // Splattered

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

// Step 2: Define the state transitions
reg [3:0] state;
reg [3:0] next_state;
reg [3:0] previous_state; // Added to store the previous state
reg [3:0] previous_previous_state; // Added to store the previous previous state

// Step 3: Define the output logic
always @(*) begin
    case (state)
        WL: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b0;
        end
        WR: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
            aaah = 1'b0;
            digging = 1'b0;
        end
        F: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b1;
            digging = 1'b0;
        end
        D: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b1;
        end
        S: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b0;
        end
        default: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
            digging = 1'b0;
        end
    endcase
end

// Step 4: Implement the state machine
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state machine to the initial state (walking left)
        state <= WL;
        previous_state <= WL; // Initialize previous state
        previous_previous_state <= WL; // Initialize previous previous state
    end else begin
        state <= next_state;
        previous_previous_state <= previous_state; // Update previous previous state
        previous_state <= state; // Update previous state
    end
end

// Step 5: Implement the state transitions
always @(*) begin
    case (state)
        WL: begin
            if (bump_left) begin
                // Transition from walking left to walking right when bumped on the left
                next_state = WR;
            end else if (bump_right) begin
                // Transition from walking left to walking right when bumped on the right
                next_state = WR;
            end else if (!ground) begin
                // Transition from walking to falling when ground disappears
                next_state = F;
            end else if (dig) begin
                // Transition from walking to digging when dig input is high
                next_state = D;
            end else begin
                next_state = WL;
            end
        end
        WR: begin
            if (bump_right) begin
                // Transition from walking right to walking left when bumped on the right
                next_state = WL;
            end else if (bump_left) begin
                // Transition from walking right to walking left when bumped on the left
                next_state = WL;
            end else if (!ground) begin
                // Transition from walking to falling when ground disappears
                next_state = F;
            end else if (dig) begin
                // Transition from walking to digging when dig input is high
                next_state = D;
            end else begin
                next_state = WR;
            end
        end
        F: begin
            if (ground) begin
                // Transition from falling to walking when ground reappears
                if (previous_state == WL) begin
                    // If previous state was walking left, transition to walking left
                    next_state = WL;
                end else if (previous_state == WR) begin
                    // If previous state was walking right, transition to walking right
                    next_state = WR;
                end else if (previous_state == D) begin
                    // If previous state was digging, transition to digging
                    next_state = D;
                end else begin
                    // If previous state is not walking left or right, stay in falling state
                    next_state = F;
                end
            end else begin
                next_state = F;
            end
        end
        D: begin
            if (!ground) begin
                // Transition from digging to falling when ground disappears
                next_state = F;
            end else if (ground) begin
                // Stay in digging state if ground is present
                next_state = D;
            end else begin
                next_state = D;
            end
        end
        S: begin
            next_state = S;
        end
        default: begin
            next_state = WL;
        end
    endcase
end

// Step 6: Implement the falling timer
reg [4:0] fall_timer;
always @(posedge clk or posedge areset) begin
    if (areset) begin
        fall_timer <= 5'd0;
    end else if (state == F) begin
        fall_timer <= fall_timer + 1'd1;
    end else begin
        fall_timer <= 5'd0;
    end
end

// Step 7: Implement the splatter condition
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Do nothing
    end else if (fall_timer >= 5'd20 && ground) begin
        // Transition to splattered state when falling for more than 20 clock cycles and hitting the ground
        state <= S;
    end
end

// Fix: Handle the case where the Lemming was walking left or right before the fall
// and add additional logic to handle the case where the Lemming is falling and the ground reappears
always @(posedge clk or posedge areset) begin
    if (state == F && ground) begin
        // If the Lemming is falling and the ground reappears, transition to the previous state
        if (previous_state == WL) begin
            state <= WL;
        end else if (previous_state == WR) begin
            state <= WR;
        end else if (previous_state == D) begin
            state <= D;
        end
    end
end

// Fix: Handle the case where the Lemming is digging and the ground disappears
always @(posedge clk or posedge areset) begin
    if (state == D && !ground) begin
        // If the Lemming is digging and the ground disappears, transition to falling
        state <= F;
    end
end

endmodule