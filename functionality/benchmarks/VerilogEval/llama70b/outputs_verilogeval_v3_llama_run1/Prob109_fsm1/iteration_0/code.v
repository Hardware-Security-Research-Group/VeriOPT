// Step 1.1: Declare the module name as "TopModule" with the specified input and output ports.
module TopModule(
    input clk, // clock signal
    input areset, // asynchronous reset signal
    input in, // 1-bit input signal
    output reg out // 1-bit output signal
);

// Step 2.1: Identify the states in the Moore machine: A and B.
// We will use a 1-bit reg to represent the state: 0 for state A, 1 for state B.
reg state; // current state (0 for A, 1 for B)

// Step 3.1: Use a case statement to handle the different states and their corresponding transitions.
// Step 3.2: Implement the asynchronous reset to state B when areset is high.
// Step 3.3: Use a reg or logic variable to store the current state.
always @(posedge clk or negedge areset) begin
    // Step 3.2: Implement the asynchronous reset to state B when areset is high.
    if (!areset) begin
        state <= 1; // Reset to state B
    end else begin
        // Step 2.2: Define the state transitions based on the given diagram:
        case (state)
            // Step 2.2: Transition from state A
            0: begin // State A
                // Step 2.2: A (0) --0--> B
                // Step 2.2: A (0) --1--> A
                if (in) begin
                    state <= 0; // Stay in state A
                end else begin
                    state <= 1; // Transition to state B
                end
            end
            // Step 2.2: Transition from state B
            1: begin // State B
                // Step 2.2: B (1) --0--> A
                // Step 2.2: B (1) --1--> B
                if (in) begin
                    state <= 1; // Stay in state B
                end else begin
                    state <= 0; // Transition to state A
                end
            end
        endcase
    end
end

// Step 4.1: Assign the output signal "out" based on the current state.
// Step 2.3: Determine the output for each state:
// State A: out = 0
// State B: out = 1
always @(*) begin
    case (state)
        0: out <= 0; // Output for state A
        1: out <= 1; // Output for state B
    endcase
end

endmodule