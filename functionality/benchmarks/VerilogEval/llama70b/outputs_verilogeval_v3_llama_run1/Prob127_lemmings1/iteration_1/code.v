module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 1: Define the module and its interface
// The module is defined above with the required ports.

// Step 2: Determine the states and their representations
// We represent the states using a 1-bit signal, where 0 represents walking left and 1 represents walking right.
reg state;

// Step 3: Define the state transition logic
// We use a case statement to implement the state transition logic.
always @(posedge clk) begin
    // Step 4: Implement the output logic
    // Use the state signal to determine the values of walk_left and walk_right.
    if (state == 0) begin
        walk_left <= 1;
        walk_right <= 0;
    end else begin
        walk_left <= 0;
        walk_right <= 1;
    end

    // Step 3: Determine the conditions for transitioning between the two states
    if (bump_left == 1 || bump_right == 1) begin
        // If the Lemming is bumped on either side, switch directions.
        state <= ~state;
    end
end

// Step 5: Implement the reset logic
// We use an asynchronous reset to reset the state and output signals.
always @(areset) begin
    // Fix: Implement asynchronous reset
    if (!areset) begin
        // Reset the state to walking left when areset is low.
        state <= 0;
        walk_left <= 1;
        walk_right <= 0;
    end
end

// Step 6: Combine the state transition and output logic
// We use an always block to combine the state transition and output logic.
// Step 7: Add the clock edge sensitivity
// We make the always block sensitive to the positive edge of the clock signal.

endmodule