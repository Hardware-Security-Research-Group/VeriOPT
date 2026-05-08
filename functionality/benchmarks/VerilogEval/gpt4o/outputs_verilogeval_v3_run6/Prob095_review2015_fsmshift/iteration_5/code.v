module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

// State parameters
parameter IDLE = 1'b0;         // IDLE state
parameter ENABLE_SHIFT = 1'b1; // State to enable shift register

// Registers to hold the current state, next state, and cycle count
reg state, next_state;
reg [2:0] cycle_count; // 3-bit counter to count up to 4

// State Transition Logic (sequential)
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure correct reset behavior
        state <= ENABLE_SHIFT; // Transition to ENABLE_SHIFT on reset
        cycle_count <= 3'd0;   // Reset cycle count to 0
    end else begin
        // Transition to the next state
        state <= next_state;
    end
end

// Next State Logic (combinational)
always @(*) begin
    case (state)
        // IDLE state logic
        IDLE: begin
            if (reset)
                next_state = ENABLE_SHIFT; // Transition to ENABLE_SHIFT on reset
            else
                next_state = IDLE; // Remain in IDLE state
        end

        // ENABLE_SHIFT state logic
        ENABLE_SHIFT: begin
            if (cycle_count < 3'd3)
                next_state = ENABLE_SHIFT; // Remain in ENABLE_SHIFT for 4 cycles
            else
                next_state = IDLE; // Transition to IDLE after 4 cycles
        end

        default: next_state = IDLE; // Default to IDLE
    endcase
end

// Output Logic (sequential)
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure shift_ena is asserted correctly on reset
        shift_ena <= 1'b1; // Assert shift_ena on reset
        cycle_count <= 3'd0; // Initialize cycle count
    end else begin
        // Set shift_ena based on the current state
        if (state == ENABLE_SHIFT) begin
            shift_ena <= 1'b1; // Assert shift_ena during ENABLE_SHIFT
            if (cycle_count < 3'd3)
                cycle_count <= cycle_count + 3'd1; // Increment cycle count
            else
                cycle_count <= 3'd0; // Reset cycle count after 4 cycles
        end else begin
            shift_ena <= 1'b0; // Deassert shift_ena in IDLE
            cycle_count <= 3'd0; // Reset cycle count in IDLE
        end
    end
end

endmodule