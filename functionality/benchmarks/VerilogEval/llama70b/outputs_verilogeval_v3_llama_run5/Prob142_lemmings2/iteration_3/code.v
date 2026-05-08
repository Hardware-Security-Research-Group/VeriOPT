`timescale 1ns/1ns

module TopModule(
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

// step1- Define the states of the Lemming
parameter WALK_LEFT = 2'b00; // initial state: walking left
parameter WALK_RIGHT = 2'b01; // state: walking right
parameter FALLING = 2'b10; // state: falling

reg [1:0] state; // current state of the Lemming
reg [1:0] prev_state; // previous state of the Lemming

// step2- Declare the module TopModule with input and output ports
// (already done in the module declaration)

// step3- Inside an always block, sensitive to the positive edge of the clk signal and the positive edge of the areset signal
always @(posedge clk or posedge areset) begin
    // step3a- Reset condition: set the state to walking left and set walk_left to 1 and walk_right to 0
    if (areset) begin
        state <= WALK_LEFT;
        prev_state <= WALK_LEFT; // step3a- Reset the prev_state variable when the areset signal is asserted
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
    end else begin
        // step3b- Normal operation: determine the next state based on the current state and the input signals
        case (state)
            WALK_LEFT: begin
                // step3c- If the current state is walking left and bump_left is 1, transition to walking right
                if (bump_left && ground) begin // Fix: added ground condition to prevent transition while falling
                    // Added comment to explain the purpose of the added condition
                    // This condition prevents the Lemming from transitioning to walking right while it is falling
                    state <= WALK_RIGHT;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                end else if (bump_right && ground) begin // Fix: added ground condition to prevent transition while falling
                    // Added comment to explain the purpose of the added condition
                    // This condition prevents the Lemming from transitioning to walking left while it is falling
                    // do nothing, stay in the same state
                end else if (!ground) begin
                    // step3e- If the current state is walking left and ground is 0, transition to falling
                    state <= FALLING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                end
            end
            WALK_RIGHT: begin
                // step3d- If the current state is walking right and bump_right is 1, transition to walking left
                if (bump_right && ground) begin // Fix: added ground condition to prevent transition while falling
                    // Added comment to explain the purpose of the added condition
                    // This condition prevents the Lemming from transitioning to walking left while it is falling
                    state <= WALK_LEFT;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                end else if (bump_left && ground) begin // Fix: added ground condition to prevent transition while falling
                    // Added comment to explain the purpose of the added condition
                    // This condition prevents the Lemming from transitioning to walking right while it is falling
                    // do nothing, stay in the same state
                end else if (!ground) begin
                    // step3e- If the current state is walking right and ground is 0, transition to falling
                    state <= FALLING;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                end
            end
            FALLING: begin
                // step3f- If the current state is falling and ground is 1, transition back to the previous walking state
                if (ground) begin
                    if (prev_state == WALK_LEFT) begin
                        state <= WALK_LEFT;
                        walk_left <= 1'b1;
                        walk_right <= 1'b0;
                    end else begin
                        state <= WALK_RIGHT;
                        walk_left <= 1'b0;
                        walk_right <= 1'b1;
                    end
                    aaah <= 1'b0;
                end else begin
                    // step5- Handle the case where the Lemming is bumped while falling
                    if (bump_left || bump_right) begin
                        // Fix: added condition to handle the case where the Lemming is bumped while falling
                        // do nothing, stay in the same state
                    end else begin
                        // do nothing, stay in the same state
                    end
                end
            end
        endcase
        // step4- Implement the output logic for walk_left, walk_right, and aaah
        // (already done in the case statement above)
        // step6- Handle the case where the ground disappears or reappears in the same cycle as a bump
        if (ground && (bump_left || bump_right)) begin
            // Fix: added condition to prevent transition while ground is present
            // Added comment to explain the purpose of the added condition
            // This condition prevents the Lemming from transitioning while the ground is present
            if (state == WALK_LEFT) begin
                state <= WALK_RIGHT;
                walk_left <= 1'b0;
                walk_right <= 1'b1;
            end else if (state == WALK_RIGHT) begin
                state <= WALK_LEFT;
                walk_left <= 1'b1;
                walk_right <= 1'b0;
            end
        end else if (!ground && (bump_left || bump_right)) begin
            // Fix: added condition to handle the case where the ground disappears or reappears in the same cycle as a bump
            // do nothing, stay in the same state
        end
        // Fix: added condition to handle the case where the Lemming is bumped while falling and the ground is present
        if (state == FALLING && (bump_left || bump_right) && ground) begin
            if (prev_state == WALK_LEFT) begin
                state <= WALK_LEFT;
                walk_left <= 1'b1;
                walk_right <= 1'b0;
            end else begin
                state <= WALK_RIGHT;
                walk_left <= 1'b0;
                walk_right <= 1'b1;
            end
            aaah <= 1'b0;
        end
        prev_state <= state; // update the prev_state variable
    end
end

// step7- Add comments to explain the purpose of each section of the code
// (already done in the code above)

// step8- Consider using more descriptive variable names to improve readability
// (done in the code above)

// step9- Consider adding a default case to the case statement to handle any unexpected states
// (not necessary in this code, as all states are handled explicitly)

endmodule