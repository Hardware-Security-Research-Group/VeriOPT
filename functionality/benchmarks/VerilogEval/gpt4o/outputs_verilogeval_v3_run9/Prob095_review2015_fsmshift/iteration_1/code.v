module TopModule (
    input clk,        // Clock signal
    input reset,      // Synchronous active high reset signal
    output reg shift_ena // Output signal to enable the shift register
);

// Parameter for the number of cycles to assert shift_ena
parameter CYCLES = 4;

// State encoding
typedef enum logic [1:0] {
    IDLE = 2'd0,   // Initial state, waiting for reset
    ASSERT = 2'd1, // Assert shift_ena for 4 cycles
    DONE = 2'd2    // Deassert shift_ena until reset
} state_t;

// Registers to hold the current state and cycle count
state_t state;
integer cycle_count;

// Step 3: Implement State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // On reset, transition to ASSERT state and reset cycle_count
        // Fix: Ensure reset logic initializes state and cycle_count
        state <= ASSERT;
        cycle_count <= 0;
    end
    else begin
        case (state)
            IDLE: begin
                // Stay in IDLE state until reset
                // Fix: Ensure IDLE state holds after DONE
                state <= IDLE;
            end
            ASSERT: begin
                // Increment cycle_count and check if it reaches the required number of cycles
                cycle_count <= cycle_count + 1;
                if (cycle_count == CYCLES - 1) begin // Fix: Correct cycle count comparison
                    // Transition to DONE state after 4 cycles
                    state <= DONE;
                end
            end
            DONE: begin
                // Stay in DONE state until reset
                state <= DONE;
            end
        endcase
    end
end

// Step 4: Implement Output Logic for shift_ena
always @(posedge clk) begin
    if (reset) begin
        // On reset, assert shift_ena
        shift_ena <= 1;
    end
    else begin
        case (state)
            ASSERT: begin
                // Assert shift_ena in ASSERT state
                shift_ena <= 1;
            end
            default: begin
                // Deassert shift_ena in IDLE and DONE states
                shift_ena <= 0;
            end
        endcase
    end
end

endmodule