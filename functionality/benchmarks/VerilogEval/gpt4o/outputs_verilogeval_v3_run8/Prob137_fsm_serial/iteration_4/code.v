module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

    // Parameters for FSM states
    parameter IDLE = 3'b000, START_BIT = 3'b001, DATA_BITS = 3'b010, STOP_BIT = 3'b011, ERROR = 3'b100;

    // Registers to hold state, bit count, and received data
    reg [2:0] state;
    reg [3:0] bit_counter;  // 4-bit counter to count 8 data bits
    reg [7:0] byte_data;    // Register to store the data byte

    // State machine logic
    always @(posedge clk) begin
        // Reset Condition: Initialize state, bit_counter, and done
        if (reset) begin
            state <= IDLE;
            bit_counter <= 4'b0000;
            done <= 0;
        end else begin
            // State Transitions
            case (state)
                IDLE: begin
                    // Look for the start bit (in == 0)
                    if (in == 1'b0) begin
                        state <= START_BIT;
                        done <= 0;  // Ensure done is deasserted
                    end
                end

                START_BIT: begin
                    // Transition to DATA_BITS state
                    state <= DATA_BITS;
                    bit_counter <= 4'b0000;
                end

                DATA_BITS: begin
                    // Shift in data bits (LSB first)
                    byte_data[bit_counter] <= in;
                    bit_counter <= bit_counter + 1;
                    // Ensure 8 bits are collected before transitioning
                    if (bit_counter == 4'b1000) begin  // Ensure correct count for 8 bits
                        state <= STOP_BIT;
                    end
                end

                STOP_BIT: begin
                    // Check for stop bit (in == 1)
                    if (in == 1'b1) begin
                        done <= 1;  // Set done when stop bit is correct
                        state <= IDLE;  // Transition back to IDLE
                    end else begin
                        state <= ERROR;  // Enter ERROR state if stop bit is incorrect
                    end
                end

                ERROR: begin
                    done <= 0;  // Ensure done is deasserted
                    // Wait for line to return to idle (in == 1)
                    if (in == 1'b1) begin
                        state <= IDLE;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule