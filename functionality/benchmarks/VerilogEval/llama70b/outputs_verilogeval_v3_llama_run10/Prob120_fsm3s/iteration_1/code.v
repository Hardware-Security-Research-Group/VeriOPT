// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input reset, 
    input in, 
    output reg out
);

// Step 2: Define the states and their representations
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Implement the state transition logic and output logic
reg [1:0] current_state; // Register to store the current state

// Step 4: Implement the output logic based on the current state
always @(*) begin
    case (current_state)
        A: out = 1'b0; // Output for state A
        B: out = 1'b0; // Output for state B
        C: out = 1'b0; // Output for state C
        D: out = 1'b1; // Output for state D
    endcase
end

// Step 5: Implement the reset logic
// Step 6: Implement the sequential logic
always @(posedge clk) begin // Fix 1: Ensure reset is synchronized with the clock
    if (reset) begin // Reset the FSM to state A when reset is high
        current_state <= A; // Step 5: Implement the reset logic
    end else begin
        case (current_state)
            A: begin
                if (!in) current_state <= A; // Next state when in is 0
                else current_state <= B; // Next state when in is 1
            end
            B: begin
                if (!in) current_state <= C; // Next state when in is 0
                else current_state <= B; // Next state when in is 1
            end
            C: begin
                if (!in) current_state <= A; // Next state when in is 0
                else current_state <= D; // Next state when in is 1
            end
            D: begin
                if (!in) current_state <= C; // Next state when in is 0
                else current_state <= B; // Next state when in is 1
            end
        endcase
    end
    // Fix 2: Added initial value to the current_state to avoid undefined state
    if ($isunknown(current_state)) begin
        $display("Warning: Current state is unknown, resetting to state A.");
        current_state <= A;
    end
end

initial begin
    current_state = A; // Fix 3: Initialize current_state to state A
end

endmodule