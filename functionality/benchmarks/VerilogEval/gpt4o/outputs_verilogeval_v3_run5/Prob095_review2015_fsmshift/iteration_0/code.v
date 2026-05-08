module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

    // Step 1: State Declaration
    localparam IDLE  = 1'b0; // State where shift_ena is not asserted
    localparam SHIFT = 1'b1; // State where shift_ena is asserted

    reg state, next_state;
    reg [2:0] shift_counter; // 3-bit counter to track 4 clock cycles

    // Step 2: State Machine Implementation
    always @(posedge clk) begin
        // 2b-i: Check if reset is active
        if (reset) begin
            state <= SHIFT;         // Initialize state to SHIFT on reset
            shift_counter <= 3'd0;  // Reset shift_counter
        end else begin
            state <= next_state;    // Update state to next_state
            // 2b-ii: Manage shift_counter
            if (state == SHIFT) begin
                shift_counter <= shift_counter + 3'd1;
            end
        end
    end

    // Step 3: Next State Logic
    always @(*) begin
        case (state)
            SHIFT: begin
                // 3a-i: Transition logic in SHIFT state
                if (shift_counter == 3'd3) begin
                    next_state = IDLE; // 3a-ii: Transition to IDLE after 4 clock cycles
                end else begin
                    next_state = SHIFT; // Remain in SHIFT until 4 cycles are completed
                end
            end
            IDLE: begin
                // 3a-iii: Remain in IDLE
                next_state = IDLE;
            end
        endcase
    end

    // Step 4: Output Logic
    always @(*) begin
        // 4a: Determine shift_ena output
        if (state == SHIFT) begin
            shift_ena = 1'b1; // 4a-i: Assert shift_ena in SHIFT state
        end else begin
            shift_ena = 1'b0; // 4a-ii: Deassert shift_ena in IDLE state
        end
    end

endmodule