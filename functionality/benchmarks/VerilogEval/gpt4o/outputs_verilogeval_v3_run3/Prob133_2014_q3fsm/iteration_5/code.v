module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

    // State Definitions
    parameter STATE_A = 1'b0;
    parameter STATE_B = 1'b1;

    // State and Counter Registers
    reg current_state, next_state;
    reg [1:0] cycle_count; // Cycle counter for tracking three cycles
    reg [1:0] w_count;     // Counter for the number of times w is 1

    // State Transition and Output Logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset state and counters correctly
            current_state <= STATE_A; // Reset to initial state STATE_A
            cycle_count <= 2'b00;     // Reset cycle counter
            w_count <= 2'b00;         // Reset w counter
            z <= 1'b0;                // Reset output z
        end else begin
            current_state <= next_state; // Update current state
            
            if (current_state == STATE_B) begin
                // Increment w count if w is 1
                if (w) w_count <= w_count + 1;
                
                // Increment cycle count
                cycle_count <= cycle_count + 1;

                // Check if cycle count reached 2 (third cycle)
                if (cycle_count == 2'b10) begin
                    // Fix: Correctly set z based on w_count after three cycles
                    if (w_count == 2'b10) begin
                        z <= 1'b1; // Set z to 1 if w=1 exactly twice
                    end else begin
                        z <= 1'b0; // Otherwise, z is 0
                    end
                    // Reset cycle and w counts for next sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end else begin
                    z <= 1'b0; // Ensure z is reset in other cycles
                end
            end
        end
    end

    // Next State Logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // Fix: Transition to STATE_B only when s=1
                if (s) next_state = STATE_B;
                else next_state = STATE_A;
            end

            STATE_B: begin
                // Remain in STATE_B to keep checking w
                next_state = STATE_B;
            end
        endcase
    end

endmodule