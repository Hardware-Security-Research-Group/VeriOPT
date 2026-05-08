module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

    // State encoding
    parameter IDLE = 3'b000, DETECT = 3'b001, SHIFT = 3'b010, COUNT = 3'b011, DONE = 3'b100;

    reg [2:0] state; // Current state of the state machine
    reg [3:0] delay; // Store the 4-bit delay value
    reg [2:0] bit_counter; // Count number of bits shifted
    reg [15:0] cycle_counter; // Count the number of clock cycles
    reg [9:0] inner_cycle_counter; // Count up to 1000 cycles
    reg [3:0] shift_reg; // Used for pattern detection

    // Pattern detection and state transitions
    always @(posedge clk) begin
        if (reset) begin
            // Reset logic
            state <= IDLE;
            shift_reg <= 4'b0000;
            delay <= 4'b0000;
            bit_counter <= 3'b000;
            cycle_counter <= 16'b0;
            inner_cycle_counter <= 10'b0;
            count <= 4'b0000;
            counting <= 1'b0;
            done <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Shift in data to detect "1101" pattern
                    shift_reg <= {shift_reg[2:0], data};
                    if (shift_reg == 4'b1101) begin
                        state <= DETECT;
                        bit_counter <= 3'b000;
                    end
                end

                DETECT: begin
                    // Shift in the next 4 bits for delay value
                    delay <= {delay[2:0], data};
                    bit_counter <= bit_counter + 1;
                    if (bit_counter == 3'b011) begin
                        // Calculate cycles for COUNT state
                        cycle_counter <= (delay + 1) * 1000 - 1; // Fix: Adjust cycle counter to exact count
                        inner_cycle_counter <= 10'b0;
                        count <= delay;
                        state <= COUNT;
                        counting <= 1'b1;
                    end
                end

                COUNT: begin
                    // Count down cycles
                    if (inner_cycle_counter < 999) begin
                        inner_cycle_counter <= inner_cycle_counter + 1;
                    end else begin
                        inner_cycle_counter <= 10'b0;
                        if (cycle_counter > 0) begin
                            cycle_counter <= cycle_counter - 1;
                            if ((cycle_counter % 1000) == 0) begin // Fix: Check to decrement count every 1000 cycles
                                if (count > 0) begin
                                    count <= count - 1;
                                end
                            end
                        end else begin
                            state <= DONE;
                            counting <= 1'b0;
                            done <= 1'b1;
                        end
                    end
                end

                DONE: begin
                    // Wait for acknowledgment
                    if (ack) begin
                        state <= IDLE;
                        done <= 1'b0;
                    end
                end
            endcase
        end
    end
endmodule