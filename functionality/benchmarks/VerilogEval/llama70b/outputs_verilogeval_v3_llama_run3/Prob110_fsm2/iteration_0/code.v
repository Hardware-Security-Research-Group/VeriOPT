module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the states and their corresponding output values
parameter OFF = 1'b0; // Define state OFF
parameter ON = 1'b1;  // Define state ON

reg current_state; // Register to hold the current state

// Step 3: Implement the state transition logic
always @(posedge clk or posedge areset) begin
    // Step 4: Implement the asynchronous reset logic
    if (areset) begin
        // Reset the state machine to state OFF
        current_state <= OFF;
    end else begin
        case (current_state)
            OFF: begin
                if (j) begin
                    // Transition to state ON if j is 1
                    current_state <= ON;
                end else begin
                    // Stay in state OFF if j is 0
                    current_state <= OFF;
                end
            end
            ON: begin
                if (k) begin
                    // Transition to state OFF if k is 1
                    current_state <= OFF;
                end else begin
                    // Stay in state ON if k is 0
                    current_state <= ON;
                end
            end
        endcase
    end
end

// Step 5: Assign the output value based on the current state
always @(*) begin
    case (current_state)
        OFF: out <= 1'b0; // Output 0 in state OFF
        ON: out <= 1'b1;  // Output 1 in state ON
    endcase
end

endmodule