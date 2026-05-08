module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Parameters for state encoding
parameter IDLE = 2'b00;
parameter SHIFT = 2'b01;
parameter COUNT = 2'b10;
parameter DONE = 2'b11;

// Constants
parameter START_PATTERN = 4'b1101;
parameter CYCLE_MULTIPLIER = 1000;

// State register
reg [1:0] state;

// Registers for pattern detection and delay
reg [3:0] pattern_reg;
reg [3:0] delay_reg;

// Additional counter to ensure 4 bits are shifted after detecting the start pattern
reg [2:0] shift_counter; // 3 bits to count up to 4

// Cycle counter
reg [13:0] cycle_counter;

// Register for current remaining time
reg [3:0] count_reg;

always @(posedge clk) begin
    if (reset) begin
        // Reset state and registers
        state <= IDLE;
        pattern_reg <= 4'b0000;
        delay_reg <= 4'b0000;
        shift_counter <= 3'd0;
        cycle_counter <= 14'd0;
        count_reg <= 4'd0;
        counting <= 1'b0;
        done <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // Shift in data into pattern_reg
                pattern_reg <= {pattern_reg[2:0], data};
                counting <= 1'b0;
                done <= 1'b0;
                // Check for start pattern
                if (pattern_reg == START_PATTERN) begin
                    state <= SHIFT;
                    shift_counter <= 3'd0; // Reset shift counter
                end
            end

            SHIFT: begin
                // Shift in the next 4 bits to delay_reg
                delay_reg <= {delay_reg[2:0], data};
                shift_counter <= shift_counter + 1;
                // Transition to COUNT state after 4 bits
                if (shift_counter == 3'd3) begin
                    state <= COUNT;
                    // Fix: Initialize cycle_counter correctly to count exactly (delay + 1) * 1000 cycles
                    cycle_counter <= ((delay_reg + 1) * CYCLE_MULTIPLIER) - 1;
                    count_reg <= delay_reg;
                    counting <= 1'b1;
                end
            end

            COUNT: begin
                // Decrement cycle_counter
                if (cycle_counter > 0) begin
                    cycle_counter <= cycle_counter - 1;
                    // Update count_reg every 1000 cycles
                    if (cycle_counter % CYCLE_MULTIPLIER == 0 && cycle_counter != 0) begin
                        count_reg <= count_reg - 1;
                    end
                end else begin
                    state <= DONE;
                    counting <= 1'b0;
                    done <= 1'b1;
                end
            end

            DONE: begin
                // Wait for ack to reset
                if (ack) begin
                    state <= IDLE;
                end
            end

            default: state <= IDLE;
        endcase
    end
end

// Assign the count output
always @(*) begin
    if (state == COUNT) begin
        count = count_reg;
    end else begin
        count = 4'd0; // Don't-care state
    end
end

endmodule