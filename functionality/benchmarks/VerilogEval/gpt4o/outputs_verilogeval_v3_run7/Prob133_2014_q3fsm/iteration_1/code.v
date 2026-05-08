module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameters (States)
parameter A = 2'b00; // State A: Initial state
parameter B = 2'b01; // State B: Checking w over three cycles
parameter C = 2'b10; // State C: Determine output z

// Registers
reg [1:0] state;       // Current state of the FSM
reg [1:0] w_count;     // Count of occurrences of w = 1 over three cycles
reg [1:0] cycle_count; // Count of cycles while in state B

// Step 1: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Corrected: Clock and Reset Logic
        state <= A;          // Set initial state to A
        w_count <= 2'b00;    // Reset w_count
        cycle_count <= 2'b00;// Reset cycle_count
        z <= 1'b0;           // Reset output z
    end else begin
        case (state)
            A: begin
                // Corrected: Initial State (A)
                if (s == 1'b1) begin
                    state <= B; // Transition to state B if s = 1
                end
            end
            B: begin
                // Corrected: State (B)
                cycle_count <= cycle_count + 1'b1; // Increment cycle_count
                if (w == 1'b1) begin
                    w_count <= w_count + 1'b1; // Increment w_count if w = 1
                end
                if (cycle_count == 2'b10) begin
                    state <= C; // Transition to state C after three cycles
                end
            end
            C: begin
                // Corrected: State (C)
                if (w_count == 2'b10) begin
                    z <= 1'b1; // Set z to 1 if w_count is exactly 2
                end else begin
                    z <= 1'b0; // Set z to 0 otherwise
                end
                // Reset cycle_count and w_count
                cycle_count <= 2'b00;
                w_count <= 2'b00;
                state <= B; // Transition back to state B
                
                // Fix: Ensure to reset the counters at the transition to B
            end
        endcase
    end
end

endmodule