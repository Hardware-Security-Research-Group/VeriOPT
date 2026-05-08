// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output out
);

// Step 2: Define the states of the Moore machine
reg state; // 1-bit register to represent the states A and B

// Step 3: Determine the state transitions
always @(posedge clk or posedge areset) begin
    // Step 5: Implement the asynchronous reset
    if (areset) begin
        // Reset into state B
        state <= 1'b1;
    end else begin
        // Step 3: Determine the state transitions
        case (state)
            1'b1: begin // State B
                if (~in) begin
                    // Transition to state A
                    state <= 1'b0;
                end else begin
                    // Stay in state B
                    state <= 1'b1;
                end
            end
            1'b0: begin // State A
                if (~in) begin
                    // Transition to state B
                    state <= 1'b1;
                end else begin
                    // Stay in state A
                    state <= 1'b0;
                end
            end
        endcase
    end
end

// Step 4: Determine the output signal
// Step 6: Assign the output signal
assign out = state; // Output signal 'out' is 1 when the current state is B and 0 when the current state is A

// Step 7: Assign the output signal (already done in Step 6)

endmodule