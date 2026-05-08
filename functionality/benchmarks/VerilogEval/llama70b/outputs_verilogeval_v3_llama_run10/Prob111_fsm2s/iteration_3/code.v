// Step 1: Define the module interface
module TopModule(
    input clk,     // Input clock signal
    input reset,   // Input active-high reset signal
    input j,       // Input j signal
    input k,       // Input k signal
    output reg out // Output signal
);

// Step 2: Define the states
parameter OFF = 1'b0; // Step 2a: Define the OFF state
parameter ON = 1'b1;  // Step 2b: Define the ON state

// Step 3: Implement the state logic
reg state; // Step 3a: Create a register to store the current state
// Fix: Initialize the state to the initial state (OFF)
initial state = OFF;
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    // Fix: Handle the reset signal correctly
    if (reset) begin // Step 4a: Check for the active-high reset signal
        state <= OFF; // Step 4b: Reset the state machine to the OFF state
        out <= 1'b0; // Reset the output to 0
    end else begin
        // Step 3b and 3c: Implement the state transitions
        case (state)
            OFF: begin
                if (j) begin // Step 3b: Transition to ON if j = 1
                    state <= ON;
                    // Fix: Set the output to 1 in the ON state
                    out <= 1'b1;
                end else begin // Step 3b: Stay in OFF if j = 0
                    state <= OFF;
                    // Fix: Set the output to 0 in the OFF state
                    out <= 1'b0;
                end
            end
            ON: begin
                if (k) begin // Step 3c: Transition to OFF if k = 1
                    state <= OFF;
                    // Fix: Set the output to 0 in the OFF state
                    out <= 1'b0;
                end else begin // Step 3c: Stay in ON if k = 0
                    state <= ON;
                    // Fix: Set the output to 1 in the ON state
                    out <= 1'b1;
                end
            end
        endcase
    end
end

// Step 6: Combine the logic into always blocks (already done in Step 3)
// Step 7: Optional default case (not necessary in this implementation)

endmodule