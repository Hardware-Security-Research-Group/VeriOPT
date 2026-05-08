module TopModule(
    input clk,          // Input clock signal
    input reset,        // Active-high synchronous reset signal
    input j,            // Input signal j
    input k,            // Input signal k
    output reg out      // Output signal
);

// State encoding
parameter OFF = 1'b0;  // State OFF
parameter ON = 1'b1;   // State ON

// Registers to hold current and next state
reg current_state, next_state;

// Step 1: Synchronous state transition logic
// This block updates the current state on the positive edge of the clock
always @(posedge clk) begin
    // Step 1a: Check for the reset condition
    if (reset) begin
        current_state <= OFF;  // Reset to state OFF
    end else begin
        current_state <= next_state;  // Update to next state
    end
end

// Step 2: Next state logic
// This block determines the next state based on the current state and inputs j, k
always @(*) begin
    case (current_state)
        OFF: begin
            if (j) begin
                next_state = ON;  // Transition to ON if j is 1
            end else begin
                next_state = OFF; // Remain in OFF if j is 0
            end
        end
        ON: begin
            if (k) begin
                next_state = OFF; // Transition to OFF if k is 1
            end else begin
                next_state = ON;  // Remain in ON if k is 0
            end
        end
    endcase
end

// Step 3: Output logic
// Assign the output based on the current state
always @(*) begin
    case (current_state)
        OFF: out = 1'b0;  // Output 0 in state OFF
        ON: out = 1'b1;   // Output 1 in state ON
    endcase
end

endmodule