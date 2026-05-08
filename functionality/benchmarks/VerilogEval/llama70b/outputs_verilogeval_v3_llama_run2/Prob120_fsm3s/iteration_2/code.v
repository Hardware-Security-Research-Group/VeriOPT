// Step 1: Define the states and outputs
module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Define the states as enumeration values
parameter A = 2'd0, B = 2'd1, C = 2'd2, D = 2'd3;
reg [1:0] state; // Current state
reg [1:0] state_next; // Next state

// Step 2: Implement the state transition logic and reset logic
// Fix: Use asynchronous reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= A; // Reset to state A
    end else begin
        // Step 4: Implement the next state logic
        case (state)
            A: begin
                if (!in) begin
                    state_next <= A; // Stay in state A
                end else begin
                    state_next <= B; // Transition to state B
                end
            end
            B: begin
                if (!in) begin
                    state_next <= C; // Transition to state C
                end else begin
                    state_next <= B; // Stay in state B
                end
            end
            C: begin
                if (!in) begin
                    state_next <= A; // Transition to state A
                end else begin
                    state_next <= D; // Transition to state D
                end
            end
            D: begin
                if (!in) begin
                    state_next <= C; // Transition to state C
                end else begin
                    state_next <= B; // Transition to state B
                end
            end
        endcase
    end
end

// Step 3: Update the state
always @(posedge clk) begin
    // Fix: Update the state at the positive edge of the clock
    if (!reset) begin
        state <= state_next;
    end
end

// Step 5: Implement the output logic
// Fix: Ensure that the output values for each state are correct
always @(*) begin
    case (state)
        A: out <= 1'b0; // Output 0 in state A
        B: out <= 1'b0; // Output 0 in state B
        C: out <= 1'b0; // Output 0 in state C
        D: out <= 1'b1; // Output 1 in state D
    endcase
end

endmodule