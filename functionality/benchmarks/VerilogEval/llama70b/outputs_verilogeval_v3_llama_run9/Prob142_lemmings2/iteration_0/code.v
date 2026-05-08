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
    end else begin
        case (state)
            walking_left: begin
                if (!ground) begin
                    // Step 8: Implement the ground logic to handle the falling state
                    state <= falling;
                end else if (bump_left) begin
                    // Step 7: Implement the bump logic to switch the direction of the Lemming
                    state <= walking_right;
                end else begin
                    state <= walking_left;
                end
            end
            walking_right: begin
                if (!ground) begin
                    state <= falling;
                end else if (bump_right) begin
                    state <= walking_left;
                end else begin
                    state <= walking_right;
                end
            end
            falling: begin
                if (ground) begin
                    // Step 8: Implement the ground logic to handle the falling state
                    if (state == falling) begin
                        if (bump_left) begin
                            state <= walking_right;
                        end else if (bump_right) begin
                            state <= walking_left;
                        end else if (state == falling) begin
                            state <= walking_left;
                        end
                    end else begin
                        state <= walking_left;
                    end
                end else begin
                    state <= falling;
                end
            end
            default: begin
                state <= walking_left;
            end
        endcase
    end
end

endmodule