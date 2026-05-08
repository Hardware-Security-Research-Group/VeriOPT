module TopModule (
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 1: Define the States and Transitions
// We have two states: A and B
reg state; // 0 for A, 1 for B

// Step 2: Determine the Output Signal
// out is 1 when in state B and 0 when in state A
// This will be implemented in the state machine logic

// Step 3: Implement the State Machine
// Fix: Use a single always block for the state machine and reset logic
always @(posedge clk or negedge areset) begin
    // Fix: Check the reset signal at every clock cycle
    if (!areset) begin
        // Asynchronous reset: reset the state to B and output to 1
        state <= 1'b1; // Reset to state B
        out <= 1'b1; // Reset output to 1
    end else begin
        // State machine logic
        case (state)
            1'b0: // State A
                if (in == 1'b0) begin
                    // Transition to B
                    state <= 1'b1; 
                    out <= 1'b1; // Output 1 in state B
                end else begin
                    // Stay in A
                    state <= 1'b0; 
                    out <= 1'b0; // Output 0 in state A
                end
            1'b1: // State B
                if (in == 1'b0) begin
                    // Transition to A
                    state <= 1'b0; 
                    out <= 1'b0; // Output 0 in state A
                end else begin
                    // Stay in B
                    state <= 1'b1; 
                    out <= 1'b1; // Output 1 in state B
                end
        endcase
    end
end

endmodule