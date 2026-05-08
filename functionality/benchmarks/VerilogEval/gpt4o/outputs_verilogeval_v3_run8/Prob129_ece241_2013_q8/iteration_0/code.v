module TopModule (
    input clk,
    input aresetn,
    input x,
    output reg z
);

// State Definitions
parameter S0 = 2'b00; // Initial state, looking for the first '1'
parameter S1 = 2'b01; // Detected '1', looking for '0'
parameter S2 = 2'b10; // Detected '10', looking for '1' to complete '101'

// State Registers
reg [1:0] state;      // Current state
reg [1:0] next_state; // Next state

// State Transition Logic
always @(posedge clk or negedge aresetn) begin
    // Asynchronous reset
    if (!aresetn) begin
        state <= S0; // Reset state to S0
    end else begin
        state <= next_state; // Update state to next state
    end
end

// Next State Logic
always @(*) begin
    // Default output
    z = 0; // Default output is 0
    case (state)
        S0: begin
            if (x == 1) begin
                next_state = S1; // Detected '1', move to state S1
            end else begin
                next_state = S0; // Stay in state S0
            end
        end
        S1: begin
            if (x == 0) begin
                next_state = S2; // Detected '0', move to state S2
            end else begin
                next_state = S1; // Stay in state S1
            end
        end
        S2: begin
            if (x == 1) begin
                z = 1; // Sequence '101' detected, set output z to 1
                next_state = S1; // Move to state S1 for overlapping sequences
            end else begin
                next_state = S0; // Go back to initial state S0
            end
        end
        default: next_state = S0; // Default to initial state
    endcase
end

endmodule