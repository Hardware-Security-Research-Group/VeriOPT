module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_A = 1'b0; // Define state A
    parameter STATE_B = 1'b1; // Define state B

    // Registers to hold current state, w counter, and cycle counter
    reg state;
    reg [1:0] w_count;       // Counter for occurrences of w = 1
    reg [1:0] cycle_counter; // Counter for tracking three clock cycles

    // State Transition and Logic
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset - Fixes: Ensure reset logic initializes all relevant registers
            state <= STATE_A; // Set initial state to A on reset
            w_count <= 2'b00; // Reset w_count
            cycle_counter <= 2'b00; // Reset cycle_counter
            z <= 1'b0; // Initialize output z to 0
        end
        else begin
            case (state)
                STATE_A: begin
                    // State A Logic - Fixes: Correct handling of state transition based on input s
                    if (s) begin
                        state <= STATE_B; // Transition to state B when s = 1
                        w_count <= 2'b00; // Reset w_count for new evaluation
                        cycle_counter <= 2'b00; // Reset cycle_counter for new evaluation
                    end
                end
                STATE_B: begin
                    // State B Logic - Fixes: Ensure proper cycle counting and w_count increment
                    cycle_counter <= cycle_counter + 1'b1; // Increment cycle_counter each clock cycle
                    if (w) begin
                        w_count <= w_count + 1'b1; // Increment w_count if w = 1
                    end
                    if (cycle_counter == 2'b10) begin
                        // After three cycles - Fixes: Correct output logic based on w_count
                        if (w_count == 2'b10) begin
                            z <= 1'b1; // Set z to 1 if w_count is exactly 2
                        end else begin
                            z <= 1'b0; // Otherwise, set z to 0
                        end
                        w_count <= 2'b00; // Reset w_count for the next 3-cycle evaluation
                        cycle_counter <= 2'b00; // Reset cycle_counter for the next 3-cycle evaluation
                    end
                end
            endcase
        end
    end

endmodule