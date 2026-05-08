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

// Step 1: Define the states of the Moore state machine
// We have three states: walking left, walking right, and falling
// We will use a 2-bit encoding scheme: 00 for walking left, 01 for walking right, and 10 for falling
reg [1:0] state;
reg [1:0] previous_state; // Previous state to track the walking direction

// Step 2: Determine the state encoding
// We will use the following encoding scheme:
// 00: walking left
// 01: walking right
// 10: falling

// Step 3: Implement the state transition logic
// We will use a case statement to implement the state transitions
always @(posedge clk or posedge areset) begin
    // Step 5: Handle the asynchronous reset
    if (areset) begin
        // Reset the state machine to walking left
        state <= 2'b00;
        walk_left <= 1'b1;
        walk_right <= 1'b0;
        aaah <= 1'b0;
        previous_state <= 2'b00; // Initialize previous state to walking left
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            2'b00: begin // walking left
                // If the Lemming is bumped on the right, transition to walking right
                if (bump_right) begin
                    state <= 2'b01;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                    aaah <= 1'b0;
                    previous_state <= 2'b00; // Update previous state
                end
                // If the ground disappears, transition to falling
                else if (!ground) begin
                    state <= 2'b10;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                    previous_state <= 2'b00; // Update previous state
                end
                // If no bumps or falling, stay in the same state
                else begin
                    state <= 2'b00;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                    aaah <= 1'b0;
                end
            end
            2'b01: begin // walking right
                // If the Lemming is bumped on the left, transition to walking left
                if (bump_left) begin
                    state <= 2'b00;
                    walk_left <= 1'b1;
                    walk_right <= 1'b0;
                    aaah <= 1'b0;
                    previous_state <= 2'b01; // Update previous state
                end
                // If the ground disappears, transition to falling
                else if (!ground) begin
                    state <= 2'b10;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                    previous_state <= 2'b01; // Update previous state
                end
                // If no bumps or falling, stay in the same state
                else begin
                    state <= 2'b01;
                    walk_left <= 1'b0;
                    walk_right <= 1'b1;
                    aaah <= 1'b0;
                end
            end
            2'b10: begin // falling
                // Ignore bump signals while falling
                if (bump_left || bump_right) begin
                    // Do nothing, ignore the bump signals
                end
                // If the ground reappears, transition back to the previous walking direction
                if (ground) begin
                    // Check the previous walking direction
                    if (previous_state == 2'b00) begin
                        state <= 2'b00;
                        walk_left <= 1'b1;
                        walk_right <= 1'b0;
                        aaah <= 1'b0;
                    end else if (previous_state == 2'b01) begin
                        state <= 2'b01;
                        walk_left <= 1'b0;
                        walk_right <= 1'b1;
                        aaah <= 1'b0;
                    end
                end
                // If the ground does not reappear, stay in the falling state
                else begin
                    state <= 2'b10;
                    walk_left <= 1'b0;
                    walk_right <= 1'b0;
                    aaah <= 1'b1;
                end
            end
        endcase
    end
    // Update previous state
    previous_state <= state;
end

endmodule