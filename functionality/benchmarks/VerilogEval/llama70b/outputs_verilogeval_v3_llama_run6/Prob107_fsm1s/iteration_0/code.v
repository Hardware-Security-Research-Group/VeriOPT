module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Step 1: Define the states and their corresponding output values
// Define two states: A and B
// State A corresponds to output out = 0
// State B corresponds to output out = 1
reg state; // 1-bit register to store the current state (A or B)
reg next_state; // 1-bit register to store the next state

// Step 2: Determine the state transition logic
// Transition from B to A occurs when in = 0
// Transition from B to B occurs when in = 1
// Transition from A to B occurs when in = 0
// Transition from A to A occurs when in = 1
always @(*) begin
    // Step 4: Implement the next state logic
    case (state)
        1'b0: // State B
            if (in == 1'b0) begin
                next_state = 1'b1; // Transition from B to A
            end else begin
                next_state = 1'b0; // Transition from B to B
            end
        1'b1: // State A
            if (in == 1'b0) begin
                next_state = 1'b0; // Transition from A to B
            end else begin
                next_state = 1'b1; // Transition from A to A
            end
    endcase
end

// Step 3: Implement the state register
// Initialize the state register to state B on reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Implement the reset logic
        state <= 1'b0; // Reset the state register to state B
    end else begin
        state <= next_state; // Update the state register with the next state
    end
end

// Step 5: Implement the output logic
// Use a case statement to determine the output out based on the current state
always @(*) begin
    case (state)
        1'b0: // State B
            out = 1'b1; // Output out = 1
        1'b1: // State A
            out = 1'b0; // Output out = 0
    endcase
end

endmodule