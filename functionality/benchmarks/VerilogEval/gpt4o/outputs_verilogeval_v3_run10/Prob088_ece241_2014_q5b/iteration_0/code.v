module TopModule (
    input clk,          // Clock signal
    input areset,       // Asynchronous reset, active high
    input x,            // Input signal
    output reg z        // Output signal
);

    // Step 2: State Encoding using One-Hot Encoding
    parameter state_A = 2'b01; // One-hot encoded state A
    parameter state_B = 2'b10; // One-hot encoded state B

    // Step 3: State Register
    reg [1:0] current_state, next_state; // State registers

    // Step 3: State Register Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            current_state <= state_A; // On reset, go to state A
        end else begin
            current_state <= next_state; // Update the current state
        end
    end

    // Step 4: Next State and Output Logic
    always @(*) begin
        case (current_state)
            state_A: begin
                if (x == 0) begin
                    next_state = state_A; // Stay in state A
                    z = 0;                // Output z = 0
                end else begin
                    next_state = state_B; // Transition to state B
                    z = 1;                // Output z = 1
                end
            end
            state_B: begin
                if (x == 0) begin
                    next_state = state_B; // Stay in state B
                    z = 1;                // Output z = 1
                end else begin
                    next_state = state_B; // Stay in state B
                    z = 0;                // Output z = 0
                end
            end
            default: begin
                next_state = state_A; // Default to state A
                z = 0;                // Default output
            end
        endcase
    end

endmodule