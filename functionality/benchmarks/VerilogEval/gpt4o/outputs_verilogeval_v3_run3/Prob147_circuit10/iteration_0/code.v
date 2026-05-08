module TopModule (
    input wire clk,     // Clock signal
    input wire a,       // Input a
    input wire b,       // Input b
    output reg q,       // Output q
    output reg state    // Output state representing the flip-flop state
);

// Step 2: Declare the Internal Register
// Register to hold the current state of the flip-flop
reg current_state;

// Step 3: Implement Sequential Logic
always @(posedge clk) begin
    // Step 5: Determine Condition for State Transition
    if (a && !b) begin
        // Toggle the state if a is 1 and b is 0
        current_state <= ~current_state;
    end else if (a && b) begin
        // Set the state to 1 if both a and b are 1
        current_state <= 1;
    end else begin
        // Maintain the current state if other conditions
        current_state <= current_state;
    end
    
    // Step 6: Assign Output q
    // Update q based on the updated current_state
    q <= current_state;
end

// Step 4: Implement Combinational Logic
// Assign the updated state to the state output
always @(*) begin
    state = current_state;
end

endmodule