module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

    // Parameters for state encoding
    parameter STATE_A = 1'b0;
    parameter STATE_B = 1'b1;

    // Registers to hold current state, w counter, and cycle counter
    reg state;
    reg [1:0] w_count;       // Counter for w = 1 occurrences
    reg [1:0] cycle_counter; // Counter for three clock cycles

    // State Transition and Logic
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous reset: Step 4
            state <= STATE_A; // Reset to initial state A
            w_count <= 2'b00;
            cycle_counter <= 2'b00;
            z <= 1'b0;
        end
        else begin
            case (state)
                STATE_A: begin
                    // State A Logic: Step 5
                    if (s) begin
                        state <= STATE_B; // Transition to state B
                        w_count <= 2'b00; // Reset w count
                        cycle_counter <= 2'b00; // Reset cycle counter
                    end
                end
                STATE_B: begin
                    // State B Logic: Step 5
                    cycle_counter <= cycle_counter + 1'b1; // Increment cycle counter
                    if (w) begin
                        w_count <= w_count + 1'b1; // Increment w count if w = 1
                    end
                    if (cycle_counter == 2'b10) begin
                        // After three cycles
                        if (w_count == 2'b10) begin
                            z <= 1'b1; // Set z to 1 if w_count is exactly 2
                        end else begin
                            z <= 1'b0; // Otherwise, set z to 0
                        end
                        w_count <= 2'b00; // Reset w count
                        cycle_counter <= 2'b00; // Reset cycle counter
                    end
                end
            endcase
        end
    end

endmodule