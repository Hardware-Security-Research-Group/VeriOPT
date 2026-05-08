module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// State Parameters
// Step 1: Define state encoding parameters
parameter OFF = 1'b0, ON = 1'b1;

// State Registers
// Step 2: Declare registers for current state and next state
reg current_state, next_state;

// Step 3: State Register and Output Logic
// Always block sensitive to positive edge of clock
always @(posedge clk) begin
    // Implement synchronous reset logic
    if (reset) begin
        current_state <= OFF; // Reset to OFF state
    end else begin
        current_state <= next_state; // Update current state to next state
    end
end

// Step 4: Next State Logic
// Always block to determine next state based on current state and inputs
always @(*) begin
    case (current_state)
        OFF: begin
            // If in OFF state
            if (j == 1'b1) begin
                next_state = ON; // Transition to ON state
            end else begin
                next_state = OFF; // Remain in OFF state
            end
        end
        ON: begin
            // If in ON state
            if (k == 1'b1) begin
                next_state = OFF; // Transition to OFF state
            end else begin
                next_state = ON; // Remain in ON state
            end
        end
    endcase
end

// Step 5: Output Logic
// Determine output based on current state
always @(*) begin
    case (current_state)
        OFF: out = 1'b0; // Output is 0 in OFF state
        ON: out = 1'b1;  // Output is 1 in ON state
    endcase
end

endmodule