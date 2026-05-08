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
// This will be implemented in Step 5

// Step 3: Implement the State Machine
// Fix: Use a separate always block for the asynchronous reset logic
always @(negedge areset) begin
    // Asynchronous reset: reset the state to B and output to 1
    // Fix: Ensure the reset is properly asynchronous
    state <= 1'b1; // Reset to state B
    out <= 1'b1; // Reset output to 1
end

always @(posedge clk) begin
    if (areset) begin // Check if reset is active
        // Do nothing, let the asynchronous reset block handle it
    end else begin
        // Update the state based on the input signal and current state
        case (state)
            1'b0: // State A
                if (in == 1'b0) begin
                    state <= 1'b1; // Transition to B
                end else begin
                    state <= 1'b0; // Stay in A
                end
            1'b1: // State B
                if (in == 1'b0) begin
                    state <= 1'b0; // Transition to A
                end else begin
                    state <= 1'b1; // Stay in B
                end
        endcase
    end
end

// Step 5: Assign the Output Signal
// Fix: Use an always @(*) block for the output logic to ensure it's properly combinational
always @(*) begin
    // out is 1 when in state B and 0 when in state A
    if (state == 1'b1) begin
        out <= 1'b1;
    end else begin
        out <= 1'b0;
    end
end

endmodule