module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

    // Step 2: Define the states for the FSM
    parameter STATE_A = 1'b0;
    parameter STATE_B = 1'b1;

    // Step 3: Declare registers for state, cycle, and w count
    reg current_state, next_state;
    reg [1:0] cycle_count; // 2-bit counter for cycles (0 to 2)
    reg [1:0] w_count;     // 2-bit counter for counting w=1

    // Step 3: State transition logic
    always @(posedge clk) begin
        if (reset) begin
            current_state <= STATE_A; // Reset to initial state
            cycle_count <= 2'b00;     // Reset cycle counter
            w_count <= 2'b00;         // Reset w count
            z <= 1'b0;                // Reset output
        end else begin
            current_state <= next_state; // Update state
            if (current_state == STATE_B) begin
                // Count the number of times w is 1
                if (w) w_count <= w_count + 1;
                
                // Increment cycle count in STATE_B
                cycle_count <= cycle_count + 1;

                // Check if cycle count reached 3
                if (cycle_count == 2'b10) begin
                    // Step 4: Set z based on w_count
                    if (w_count == 2'b10) begin
                        z <= 1'b1; // Set z to 1 if w=1 exactly twice
                    end else begin
                        z <= 1'b0; // Otherwise, z is 0
                    end
                    // Reset cycle and w counts for next sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end
            end
        end
    end

    // Step 3: Next state logic
    always @(*) begin
        case (current_state)
            STATE_A: begin
                // Transition to STATE_B when s=1
                if (s) next_state = STATE_B;
                else next_state = STATE_A;
            end

            STATE_B: begin
                // Remain in STATE_B to keep checking w
                if (cycle_count == 2'b10) next_state = STATE_B;
                else next_state = STATE_B;
            end
        endcase
    end

endmodule