module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the module and its interface
// (already done in the module declaration)

// Step 2: Determine the state encoding
// Let's assign B as 1 and A as 0
reg state; // 1-bit state register

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 5: Handle the reset condition
    if (reset) begin
        // Transition to the reset state B
        state <= 1'b1;
    end else begin
        // Use a case statement to handle the state transitions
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

// Step 4: Implement the output logic
// Since this is a Moore state machine, the output out is a function of the current state only
always @(*) begin
    // Step 7: Connect the state register to the output logic
    case (state)
        1'b1: begin // State B
            out <= 1'b1;
        end
        1'b0: begin // State A
            out <= 1'b0;
        end
    endcase
end

// Step 6: Implement the state register
// (already done in the reg state declaration)

endmodule