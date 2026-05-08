module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 2: State Definition using one-hot encoding
parameter STATE_A = 2'b01;
parameter STATE_B = 2'b10;

// Step 3: State Register
reg [1:0] state, next_state;

// Step 4: Next State Logic and Output Logic
always @(*) begin
    // Default next state is the current state
    next_state = state;
    
    // Default output
    z = 0;
    
    // Fix: Handle asynchronous reset correctly
    if (areset) begin
        next_state = STATE_A;
        z = 0; // Ensure output z is reset as well
    end else begin
        case (state)
            STATE_A: begin
                // Transition logic for state A
                if (x == 0) begin
                    next_state = STATE_A;
                    z = 0; // Output for state A with x=0
                end else begin
                    next_state = STATE_B;
                    z = 1; // Output for state A with x=1
                end
            end
            STATE_B: begin
                // Transition logic for state B
                if (x == 0) begin
                    next_state = STATE_B;
                    z = 1; // Output for state B with x=0
                end else begin
                    next_state = STATE_B;
                    z = 0; // Output for state B with x=1
                end
            end
            default: begin
                next_state = STATE_A; // Default case to handle unexpected states
                z = 0; // Ensure default output
            end
        endcase
    end
end

// Step 6: State Transition
always @(posedge clk or posedge areset) begin
    // Fix: Ensure asynchronous reset sets the state to STATE_A and clears output
    if (areset) begin
        state <= STATE_A; // Reset state to STATE_A
    end else begin
        state <= next_state; // Update state to next_state
    end
end

endmodule