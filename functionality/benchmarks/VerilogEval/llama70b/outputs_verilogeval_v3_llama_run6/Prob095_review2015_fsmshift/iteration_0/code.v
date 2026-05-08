module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Step 1: Define the Module and Ports
// The module is defined above with the specified input and output ports: clk, reset, and shift_ena.

// Step 2: Determine the State Machine Requirements
// For simplicity, we can use a single state machine with a counter to track the number of clock cycles.

// Step 3: Implement the State Machine Logic
reg [1:0] state; // Initial state (0), enabling shift register (1), and counting cycles (2)
reg [1:0] counter; // Counter to track the number of clock cycles

always @(posedge clk) begin
    // Step 4: Handle Reset Condition
    if (reset) begin // Reset is active high
        // Step 5: Implement Synchronous Reset
        // Reset the state machine and counter on the positive edge of the clock
        state <= 2'b10; // State to enable shift register for 4 cycles
        counter <= 2'b00; // Reset the counter
        shift_ena <= 1'b1; // Assert shift_ena
    end else begin
        // Step 6: Define the Counter and Shift Enable Logic
        case (state)
            2'b00: begin // Initial state
                shift_ena <= 1'b0; // Deassert shift_ena
                if (counter == 2'b11) begin // Counter has reached 4 cycles
                    state <= 2'b00; // Return to initial state
                    counter <= 2'b00; // Reset the counter
                end
            end
            2'b01: begin // Enabling shift register
                shift_ena <= 1'b1; // Assert shift_ena
                state <= 2'b10; // Move to counting state
                counter <= 2'b00; // Reset the counter
            end
            2'b10: begin // Counting cycles
                if (counter == 2'b11) begin // Counter has reached 4 cycles
                    state <= 2'b00; // Return to initial state
                    counter <= 2'b00; // Reset the counter
                    shift_ena <= 1'b0; // Deassert shift_ena
                end else begin
                    counter <= counter + 1'b1; // Increment the counter
                end
            end
        endcase
    end
end

// Step 7: Combine the State Machine and Counter Logic
// The state machine and counter logic are combined above.

endmodule