module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Declare the parameters for the states (B and A)
parameter B = 1'b0, A = 1'b1;

// Step 2: Declare a register to store the current state of the state machine
reg current_state;

// Step 3: Implement the reset logic to set the state machine to the reset state (B) when the reset signal is active-high
// Fix 1: Changed the sensitivity list to only include the positive edge of the clock signal
always @(posedge clk) begin
    // Step 4: Reset logic
    // Fix 2: Changed the reset condition to check for the low level of the reset signal
    if (~reset) begin
        // Step 4a: Reset the current state to B
        current_state <= B;
        // Step 4b: Set the output to 1
        out <= 1'b1;
    end else begin
        // Step 5: State transition logic
        case (current_state)
            B: begin
                // Step 5a: Transition from B to A when in is 0
                if (~in) begin
                    // Fix 3: Transition to state A when in is 0
                    current_state <= A;
                    // Step 5b: Set the output to 1
                    out <= 1'b1;
                end else begin
                    // Step 5c: Stay in state B when in is 1
                    current_state <= B;
                    // Step 5d: Set the output to 1
                    out <= 1'b1;
                end
            end
            A: begin
                // Step 5e: Transition from A to B when in is 0
                if (~in) begin
                    // Fix 4: Transition to state B when in is 0
                    current_state <= B;
                    // Step 5f: Set the output to 0
                    // Fix 5: Corrected output value for state A when in is 0
                    out <= 1'b0;
                end else begin
                    // Step 5g: Stay in state A when in is 1
                    current_state <= A;
                    // Step 5h: Set the output to 0
                    // Fix 6: Corrected output value for state A when in is 1
                    out <= 1'b0;
                end
            end
        endcase
    end
end

endmodule