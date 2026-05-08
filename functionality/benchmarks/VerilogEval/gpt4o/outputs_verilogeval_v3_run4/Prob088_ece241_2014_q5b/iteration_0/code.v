module TopModule (
    input clk,        // Clock signal
    input areset,     // Asynchronous reset (active high)
    input x,          // Input signal
    output reg z      // Output signal
);

// Step 2: State Encoding using one-hot encoding
parameter state_A = 2'b01;  // One-hot encoding for state A
parameter state_B = 2'b10;  // One-hot encoding for state B

// Step 3: Declare state registers
reg [1:0] current_state, next_state;  // 2-bit registers for current and next state

// Step 4: State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // If reset is active, set current_state to state_A
        current_state <= state_A;
    end else begin
        // Otherwise, update current_state to next_state
        current_state <= next_state;
    end
end

// Step 5: Next State and Output Logic
always @(*) begin
    // Determine next_state and output z based on current_state and input x
    case (current_state)
        state_A: begin
            if (x) begin
                next_state = state_B;  // Transition to state_B
                z = 1;                 // Output 1 for transition A -> B
            end else begin
                next_state = state_A;  // Stay in state_A
                z = 0;                 // Output 0 for staying in A
            end
        end
        state_B: begin
            if (x) begin
                next_state = state_B;  // Stay in state_B
                z = 0;                 // Output 0 for staying in B with x = 1
            end else begin
                next_state = state_B;  // Stay in state_B
                z = 1;                 // Output 1 for staying in B with x = 0
            end
        end
        default: begin
            next_state = state_A;      // Default to state_A
            z = 0;                     // Default output
        end
    endcase
end

endmodule