module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

    // State encoding
    localparam state_A = 1'b0;
    localparam state_B = 1'b1;

    // Registers for state, count, and w_count
    reg current_state, next_state;
    reg [1:0] count;
    reg [1:0] w_count;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset Logic: Reset all registers
            current_state <= state_A;
            count <= 2'b00;
            w_count <= 2'b00;
            z <= 1'b0;
        end else begin
            // Update the current state with next state
            current_state <= next_state;
        end
    end

    // State Transition Logic: Determine next state and update counters
    always @(*) begin
        next_state = current_state; // Default to no state change
        case (current_state)
            state_A: begin
                // Transition to state_B on s = 1
                if (s) begin
                    next_state = state_B;
                end
            end
            state_B: begin
                if (count == 2'b11) begin
                    // Fix: Correct the cycle at which z is set and counters are reset
                    if (w_count == 2'b10) begin
                        z <= 1'b1; // Set z = 1 if w_count = 2
                    end else begin
                        z <= 1'b0; // Otherwise, set z = 0
                    end
                    count = 2'b00; // Reset count after three cycles
                    w_count = 2'b00; // Reset w_count after checking
                end else begin
                    count = count + 1;
                    if (w) begin
                        w_count = w_count + 1; // Increment w_count if w = 1
                    end
                end
            end
        endcase
    end

    // Output Logic
    always @(posedge clk) begin
        if (current_state == state_B && count == 2'b11) begin
            if (w_count == 2'b10) begin
                z <= 1'b1; // Set z = 1 if w_count = 2 after three cycles
            end else begin
                z <= 1'b0; // Otherwise, set z = 0
            end
        end else begin
            z <= 1'b0; // Ensure z is reset in other states
        end
    end

endmodule