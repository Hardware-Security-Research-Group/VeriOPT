module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

    // Parameters for state machine states
    parameter IDLE = 3'd0, DETECT = 3'd1, LOAD_DELAY = 3'd2, COUNT = 3'd3, WAIT_ACK = 3'd4;

    reg [2:0] state, next_state;  // Current and next state registers
    reg [6:0] shift_reg;          // Shift register for sequence detection and delay loading
    reg [3:0] delay_reg;          // Register for storing delay value
    reg [9:0] cycle_counter;      // 10-bit counter for 1000 clock cycles

    // Sequential logic for state transitions and register updates
    always @(posedge clk) begin
        if (reset) begin
            // Reset logic: Initialize all registers
            state <= IDLE;
            count <= 4'bxxxx;  // Don't-care value when not counting
            counting <= 0;
            done <= 0;
            shift_reg <= 7'b0;
            delay_reg <= 4'b0;
            cycle_counter <= 10'd0;
        end else begin
            // Update the current state to the next state
            state <= next_state;

            case (state)
                IDLE: begin
                    // IDLE state: Shift in data and check for the 1101 sequence
                    shift_reg <= {shift_reg[5:0], data};
                    if (shift_reg[6:3] == 4'b1101) begin
                        next_state <= DETECT;
                    end else begin
                        next_state <= IDLE;
                    end
                end

                DETECT: begin
                    // DETECT state: Shift in next 4 bits and load delay
                    shift_reg <= {shift_reg[5:0], data};
                    if (shift_reg[2:0] == 3'b010) begin // Corrected condition for detecting end of delay input
                        delay_reg <= {shift_reg[6:3], data};
                        next_state <= LOAD_DELAY;
                    end else begin
                        next_state <= DETECT;
                    end
                end

                LOAD_DELAY: begin
                    // LOAD_DELAY state: Initialize counters
                    count <= delay_reg;
                    cycle_counter <= 10'd0; // Ensures cycle counter starts at 0
                    next_state <= COUNT;
                end

                COUNT: begin
                    // COUNT state: Counting logic
                    counting <= 1;
                    if (cycle_counter == 10'd999) begin
                        cycle_counter <= 10'd0;
                        if (count == 4'd0) begin
                            // Counting completed: Transition to WAIT_ACK
                            counting <= 0;
                            done <= 1;
                            next_state <= WAIT_ACK;
                        end else begin
                            // Decrement count and continue counting
                            count <= count - 1;
                            next_state <= COUNT;
                        end
                    end else begin
                        // Increment cycle counter
                        cycle_counter <= cycle_counter + 1;
                        next_state <= COUNT;
                    end
                end

                WAIT_ACK: begin
                    // WAIT_ACK state: Wait for acknowledgment
                    done <= 1;
                    if (ack) begin
                        // Acknowledgment received: Reset done and go to IDLE
                        done <= 0;
                        next_state <= IDLE;
                    end else begin
                        next_state <= WAIT_ACK;
                    end
                end

                default: next_state <= IDLE;
            endcase
        end
    end

endmodule