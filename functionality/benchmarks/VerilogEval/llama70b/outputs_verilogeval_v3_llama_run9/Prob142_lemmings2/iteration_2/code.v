// Step 1: Declare the module TopModule with the given interface
module TopModule (
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// Step 2: Define the states of the finite state machine
parameter walking_left = 2'b00;
parameter walking_right = 2'b01;
parameter falling = 2'b10;

// Step 3: Determine the state transitions based on the given conditions
reg [1:0] state;
reg prev_state; // Added a register to keep track of the previous state

// Step 4: Implement the output logic based on the current state
always @(*) begin
    case (state)
        walking_left: begin
            walk_left = 1'b1;
            walk_right = 1'b0;
            aaah = 1'b0;
        end
        walking_right: begin
            walk_left = 1'b0;
            walk_right = 1'b1;
            aaah = 1'b0;
        end
        falling: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b1;
        end
        default: begin
            walk_left = 1'b0;
            walk_right = 1'b0;
            aaah = 1'b0;
        end
    endcase
end

// Step 5: Implement the state machine using a always block sensitive to the positive edge of the clock and the asynchronous reset signal
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 6: Use a parameter to define the initial state of the Lemming (e.g., walking_left)
        state <= walking_left;
        prev_state <= walking_left; // Initialize prev_state to walking_left
    end else begin
        case (state)
            walking_left: begin
                // Fix: Do not change direction when falling
                if (!ground) begin
                    state <= falling;
                end else if (bump_left && !bump_right) begin
                    // Fix: Change direction when bumped on the left
                    state <= walking_right;
                end else if (bump_right && !bump_left) begin
                    // Fix: Do not change direction when bumped on the right
                    state <= walking_left;
                end else if (bump_left && bump_right) begin
                    // Fix: Change direction when both bumped on the left and right
                    state <= walking_right;
                end else begin
                    state <= walking_left;
                end
            end
            walking_right: begin
                // Fix: Do not change direction when falling
                if (!ground) begin
                    state <= falling;
                end else if (bump_left && !bump_right) begin
                    // Fix: Change direction when bumped on the left
                    state <= walking_left;
                end else if (bump_right && !bump_left) begin
                    // Fix: Do not change direction when bumped on the right
                    state <= walking_right;
                end else if (bump_left && bump_right) begin
                    // Fix: Change direction when both bumped on the left and right
                    state <= walking_left;
                end else begin
                    state <= walking_right;
                end
            end
            falling: begin
                // Fix: Resume walking in the same direction when ground reappears
                if (ground) begin
                    state <= prev_state;
                end else begin
                    state <= falling;
                end
            end
            default: begin
                state <= walking_left;
            end
        endcase
        // Fix: Update prev_state to keep track of the previous state
        prev_state <= state;
    end
end

endmodule