// Step 1: Define the module and its interface
module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 2: Define the states and their encoding
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Implement the state transition logic
reg [1:0] current_state; // Current state register
reg [1:0] next_state; // Next state register

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output value based on the current state
    case (current_state)
        A: out = 1'b0; // Output for state A
        B: out = 1'b0; // Output for state B
        C: out = 1'b0; // Output for state C
        D: out = 1'b1; // Output for state D
    endcase
end

// Step 5: Implement the asynchronous reset
always @(posedge clk or negedge areset) begin
    if (~areset) begin // Asynchronous reset condition
        // Reset the state to A
        current_state <= A;
        next_state <= A; // Reset next_state to A
        // Fix: Reset the output to 0 when asynchronous reset is asserted
        out <= 1'b0; 
    end else begin
        // Update the current state register
        current_state <= next_state;
    end
end

// Step 6: Implement the sequential logic
// Fix: Change the sensitivity list to @(posedge clk) to ensure that next_state is only updated on the positive edge of the clock
always @(posedge clk) begin
    // Determine the next state based on the current state and input
    case (current_state)
        A: begin
            if (~in) begin // Input is 0
                next_state = A; // Stay in state A
            end else begin
                next_state = B; // Transition to state B
            end
        end
        B: begin
            if (~in) begin // Input is 0
                next_state = C; // Transition to state C
            end else begin
                next_state = B; // Stay in state B
            end
        end
        C: begin
            if (~in) begin // Input is 0
                next_state = A; // Transition to state A
            end else begin
                next_state = D; // Transition to state D
            end
        end
        D: begin
            if (~in) begin // Input is 0
                next_state = C; // Transition to state C
            end else begin
                next_state = B; // Transition to state B
            end
        end
    endcase
end

// Fix: Initialize the current state, next state, and output to their default values
initial begin
    current_state = A; // Initialize the current state to A
    next_state = A; // Initialize next state to A
    out = 1'b0; // Initialize the output to 0
end

endmodule