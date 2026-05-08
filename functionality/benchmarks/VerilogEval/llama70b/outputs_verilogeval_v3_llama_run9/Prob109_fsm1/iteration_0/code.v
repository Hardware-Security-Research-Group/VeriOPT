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
always @(posedge clk or negedge areset) begin
    // Step 4: Implement the Asynchronous Reset
    if (!areset) begin
        // Reset the state to B asynchronously
        state <= 1'b1;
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
always @(*) begin
    // out is 1 when in state B and 0 when in state A
    if (state == 1'b1) begin
        out <= 1'b1;
    end else begin
        out <= 1'b0;
    end
end

endmodule