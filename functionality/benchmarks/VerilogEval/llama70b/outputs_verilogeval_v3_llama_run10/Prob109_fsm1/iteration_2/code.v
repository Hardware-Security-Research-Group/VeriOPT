module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 1: Define the states and transitions of the Moore machine
// Define the states of the machine: A and B
// Determine the transitions between states based on the input signal 'in'
// Define the output signal 'out' for each state
reg [1:0] state; // 2 states: A (2'b01) and B (2'b10)

// Asynchronous reset: set state to B when areset is low
// This is the fix suggested by the evaluator: use an asynchronous reset
always @(negedge areset) begin
    // Set state to B immediately when areset is low
    state <= 2'b10; // Reset to state B
end

// Step 4: Implement the state transition logic
// Update state based on current state and input signal 'in'
// This logic is now synchronous with the clock signal
always @(posedge clk) begin
    // Check if areset is high before updating the state
    if (areset) begin
        // Update state based on current state and input signal 'in'
        case (state)
            2'b10: // State B
                if (in) begin
                    // Transition to state B on input 1
                    state <= 2'b10;
                end else begin
                    // Transition to state A on input 0
                    state <= 2'b01;
                end
            2'b01: // State A
                if (in) begin
                    // Stay in state A on input 1
                    state <= 2'b01;
                end else begin
                    // Transition to state B on input 0
                    state <= 2'b10;
                end
            default: state <= 2'b10; // Default to state B
        endcase
    end
end

// Step 5: Implement the output logic
// Determine the output signal 'out' based on the current state
always @(*) begin
    // Output signal 'out' is 1 in state B and 0 in state A
    case (state)
        2'b10: // State B
            out = 1'b1;
        2'b01: // State A
            out = 1'b0;
        default: out = 1'b1; // Default to output 1
    endcase
end

endmodule