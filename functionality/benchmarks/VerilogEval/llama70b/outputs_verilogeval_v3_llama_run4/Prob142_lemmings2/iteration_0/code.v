// Step 1: Define the states and transitions
// The Lemming can be in one of three states: walking left, walking right, and falling
// Define the states as enumerations
module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    output walk_left,
    output walk_right,
    output aaah
);

// Step 2: Determine the state machine type
// Since the output signals depend only on the current state and not on the input signals,
// a Moore state machine is suitable
// Define the state machine parameters
parameter IDLE_LEFT = 2'b00;
parameter IDLE_RIGHT = 2'b01;
parameter FALLING = 2'b10;

// Step 3: Define the state machine parameters
// Define the number of states required to model the Lemming's behavior
reg [1:0] state;
reg [1:0] next_state;

// Step 4: Implement the state machine logic
// Write the Verilog code for the state machine using an always block
always @(posedge clk or posedge areset) begin
    // Step 5: Handle the reset condition
    // Implement the asynchronous reset logic to reset the Lemming machine to walk left when areset is asserted
    if (areset) begin
        state <= IDLE_LEFT;
    end else begin
        // Step 4: Implement the state machine logic
        // Use a case statement to handle the different states and transitions
        case (state)
            IDLE_LEFT: begin
                // If the Lemming is bumped on the right, it will walk left
                if (bump_right) begin
                    next_state <= IDLE_RIGHT;
                end else if (~ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= IDLE_LEFT;
                end
            end
            IDLE_RIGHT: begin
                // If the Lemming is bumped on the left, it will walk right
                if (bump_left) begin
                    next_state <= IDLE_LEFT;
                end else if (~ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= IDLE_RIGHT;
                end
            end
            FALLING: begin
                // If the ground reappears, the Lemming will resume walking in the same direction as before the fall
                if (ground) begin
                    // If the Lemming was walking left before the fall, it will resume walking left
                    if (next_state == IDLE_LEFT) begin
                        next_state <= IDLE_LEFT;
                    end else begin
                        next_state <= IDLE_RIGHT;
                    end
                end else begin
                    next_state <= FALLING;
                end
            end
            default: begin
                next_state <= IDLE_LEFT;
            end
        endcase
        state <= next_state;
    end
end

// Step 6: Implement the output logic
// Write the Verilog code for the output logic using assign statements
assign walk_left = (state == IDLE_LEFT);
assign walk_right = (state == IDLE_RIGHT);
assign aaah = (state == FALLING);

endmodule