module TopModule (
    input [5:0] y,  // 6-bit input representing the current state
    input w,        // 1-bit input representing the input condition
    output reg Y1,  // Output for state E
    output reg Y3,  // Output for state F
    output Y2,      // Next-state signal for state B
    output Y4       // Next-state signal for state D
);

    // Step 2: State Transition Logic
    // Implement the state transition logic as per the state diagram

    // Step 3: Logic Equations for Y2 and Y4
    // FIX: Ensure logic equations match the expected behavior.
    assign Y2 = y[0] & ~w; // Transition to state B from A when w == 0
    assign Y4 = (y[1] & w) | (y[2] & w) | (y[4] & w) | (y[5] & w); // Transition to state D based on the conditions

    // Step 4: Output Logic
    always @(*) begin
        // Y1 is high when in state E
        Y1 = y[4]; 
        
        // Y3 is high when in state F
        Y3 = y[5];
    end

    // Step 5: Reset Logic
    // Reset logic is implicit in the input y[5:0] as one-hot encoded states
    // No additional reset handling is needed within the module for the output signals

endmodule