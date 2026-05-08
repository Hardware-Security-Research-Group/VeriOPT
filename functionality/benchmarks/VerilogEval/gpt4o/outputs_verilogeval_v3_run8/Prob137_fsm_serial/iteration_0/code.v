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
        // Step 3a: Reset Condition
        if (reset) begin
            state <= IDLE;
            bit_counter <= 4'b0000;
            done <= 0;
        end else begin
            // Step 3b: State Transitions
            case (state)
                IDLE: begin
                    // Look for the start bit
                    if (in == 1'b0) begin
                        state <= START_BIT;
                        done <= 0;
                    end
                end

                START_BIT: begin
                    // Transition to data bits state
                    state <= DATA_BITS;
                    bit_counter <= 4'b0000;
                end

                DATA_BITS: begin
                    // Shift in data bits
                    byte_data[bit_counter] <= in;
                    bit_counter <= bit_counter + 1;
                    if (bit_counter == 4'b0111) begin
                        state <= STOP_BIT;
                    end
                end

                STOP_BIT: begin
                    // Check for stop bit
                    if (in == 1'b1) begin
                        done <= 1;
                        state <= IDLE;
                    end else begin
                        state <= ERROR;
                    end
                end

                ERROR: begin
                    // Wait for line to return to idle
                    if (in == 1'b1) begin
                        state <= IDLE;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule