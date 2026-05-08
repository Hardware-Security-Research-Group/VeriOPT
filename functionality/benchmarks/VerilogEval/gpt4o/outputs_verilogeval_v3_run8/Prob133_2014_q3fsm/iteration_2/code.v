module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameter definitions for the FSM states
parameter A = 2'b00;
parameter B = 2'b01;

// Registers to hold the current state, next state, and counters
reg [1:0] state, next_state;
reg [1:0] count;    // 2-bit counter for clock cycles
reg [1:0] w_count;  // 2-bit counter for number of times w = 1

// Step 1: State Transition Logic and Reset Handling
always @(posedge clk) begin
    // Synchronous reset
    if (reset) begin
        state <= A;       // Initialize state to A
        count <= 2'b00;   // Initialize cycle counter to 0
        w_count <= 2'b00; // Initialize w counter to 0
        z <= 1'b0;        // Initialize output z to 0
    end else begin
        state <= next_state; // Update state to next state
    end
end

// Step 2: Next State Logic
always @(*) begin
    // Default next state is the current state
    next_state = state;
    case (state)
        A: begin
            // Remain in state A as long as s = 0
            if (s) begin
                next_state = B; // Transition to state B if s = 1
            end
        end
        B: begin
            // Increment cycle counter
            if (w) begin
                w_count = w_count + 1; // Increment w_count if w = 1
            end
            count = count + 1; // Increment cycle count

            // Check if three cycles have been completed
            if (count == 2'b10) begin
                // Determine output z based on w_count
                if (w_count == 2'b10) begin
                    z = 1'b1; // Set z to 1 if w_count is exactly 2
                end else begin
                    z = 1'b0; // Set z to 0 otherwise
                end
                // Reset count and w_count for the next three cycles
                count = 2'b00;
                w_count = 2'b00;
                next_state = B; // Continue checking in state B
            end else begin
                z = 1'b0; // Ensure z is reset in other cycles
            end
        end
    endcase
end

endmodule