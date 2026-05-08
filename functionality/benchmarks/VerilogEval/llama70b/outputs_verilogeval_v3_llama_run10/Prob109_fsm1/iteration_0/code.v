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

// Step 2: Declare the module and its ports
// Already done in the module declaration

// Step 3: Declare the state register and its initial value
// Declare a register to store the current state of the machine (e.g., 'state')
// Initialize the state register to state B (the reset state) asynchronously when 'areset' is high
always @(posedge clk or negedge areset) begin
    // Step 6: Asynchronous reset
    if (!areset) begin
        // Initialize the state register to state B (2'b10) when 'areset' is low
        state <= 2'b10;
    end else begin
        // Step 4: Implement the state transition logic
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
    case (state)
        2'b10: // State B
            out = 1'b1; // Output 1 in state B
        2'b01: // State A
            out = 1'b0; // Output 0 in state A
        default: out = 1'b1; // Default to output 1
    endcase
end

endmodule