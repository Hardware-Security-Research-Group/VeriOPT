// Step 1: Define the module and parameters
module TopModule (
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Define the one-hot encoding for the states
parameter A = 1'b1;
parameter B = 1'b0;

// Define the initial state
reg current_state;
// Fix: Initialize the current_state to A
initial current_state = A;

// Step 2: Determine the states and transitions
// Define the states A and B using one-hot encoding
// Determine the transitions between the states based on the input x and the current state
// Define the output z for each state and transition

// Step 3: Implement the state machine
// Use a reg to store the current state
// Use an always block to update the current state based on the input x and the current state
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the reset logic
    // Fix: Changed to if (areset) to make the reset active-high
    if (areset) begin
        // Reset the current state to state A when the reset signal is high
        current_state <= A;
        z <= 1'b0;
    end else if (posedge clk) begin
        // Use a case statement to handle the different states and transitions
        case (current_state)
            A: begin
                // A --x=0 (z=0)--> A: Stay in state A
                if (!x) begin
                    current_state <= A;
                    z <= 1'b0;
                // A --x=1 (z=1)--> B: Transition from state A to state B
                end else begin
                    current_state <= B;
                    z <= 1'b1;
                end
            end
            B: begin
                // B --x=0 (z=1)--> B: Stay in state B
                if (!x) begin
                    current_state <= B;
                    z <= 1'b1;
                // B --x=1 (z=0)--> B: Stay in state B
                end else begin
                    current_state <= B;
                    z <= 1'b0;
                end
            end
        endcase
    end
    // Fix: Add debug statement to print current state and output z
    $display("Current State: %b, z: %b", current_state, z);
end

// Step 4: Implement the output logic
// The output z is already handled in the always block above

endmodule