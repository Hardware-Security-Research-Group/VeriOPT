module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 1: Define the states and their corresponding binary representations
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 2: Declare the state register and output signal
reg [1:0] state; // Current state
reg [1:0] next_state; // Next state

// Synchronize the asynchronous reset signal with the clock (Fix: Add reset synchronization)
reg [1:0] reset_sync;
always @(posedge clk or negedge areset) begin
    // If the asynchronous reset is active, set the reset synchronization register to 2'b11
    if (~areset) begin
        reset_sync <= 2'b11; // Reset synchronization
    end else begin
        // Otherwise, shift the reset synchronization register to the right
        reset_sync <= {reset_sync[0], 1'b0}; // Reset synchronization
    end
end

// Step 3: Implement the state transition logic
always @(posedge clk) begin
    // If the reset synchronization register is 2'b11, reset the state to A (Fix: Handle asynchronous reset)
    if (reset_sync == 2'b11) begin
        state <= A; // Reset state to A
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            A: begin
                if (~in) begin
                    next_state <= A; // Stay in state A
                end else begin
                    next_state <= B; // Transition to state B
                end
            end
            B: begin
                if (~in) begin
                    next_state <= C; // Transition to state C
                end else begin
                    next_state <= B; // Stay in state B
                end
            end
            C: begin
                if (~in) begin
                    next_state <= A; // Transition to state A
                end else begin
                    next_state <= D; // Transition to state D
                end
            end
            D: begin
                if (~in) begin
                    next_state <= C; // Transition to state C
                end else begin
                    next_state <= B; // Transition to state B
                end
            end
        endcase
        state <= next_state; // Update current state
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Implement the output logic
    case (state)
        A: begin
            out <= 1'b0; // Output 0 in state A
        end
        B: begin
            out <= 1'b0; // Output 0 in state B
        end
        C: begin
            out <= 1'b0; // Output 0 in state C
        end
        D: begin
            out <= 1'b1; // Output 1 in state D
        end
    endcase
end

endmodule