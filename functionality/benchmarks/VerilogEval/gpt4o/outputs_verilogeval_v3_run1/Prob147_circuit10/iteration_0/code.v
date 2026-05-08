module TopModule (
    input clk,   // Clock input
    input a,     // Input 'a'
    input b,     // Input 'b'
    output reg q,     // Output 'q'
    output reg state  // Output 'state', representing the flip-flop state
);

    // Step 1: Initialize the Module
    // - Declare internal registers for state and output q
    // - state will hold the flip-flop state
    // - q will be derived from state based on input conditions

    // Step 2: Define Flip-Flop Logic
    // - Use always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Flip-flop logic to update 'state'
        if (b == 1) begin
            state <= ~state;  // Toggle state when 'b' is 1
        end else if (a == 1 && b == 1) begin
            state <= 0;  // Reset state when both 'a' and 'b' are 1
        end
    end

    // Step 3: Define Output Logic
    // - Define logic for 'q' based on the updated 'state'
    always @(*) begin
        q = state ^ b;  // q is XOR of state and b
    end

endmodule