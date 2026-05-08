module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// State encoding
parameter SEARCH = 2'b00, LOAD_DELAY = 2'b01, COUNT = 2'b10, WAIT_ACK = 2'b11;

// Registers and wires
reg [1:0] state; // Current state
reg [3:0] shift_reg; // Shift register for input pattern and delay
reg [3:0] delay; // Loaded delay value
reg [15:0] countdown; // Countdown register for delay counting
reg [3:0] remaining_time; // Remaining time counter
reg [2:0] bit_count; // Counter for bits shifted in

// Step 1: Define State Machine
// States are defined using parameters above

// Step 2: Initialize and Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset state and registers
        state <= SEARCH;
        shift_reg <= 4'b0000;
        delay <= 4'b0000;
        countdown <= 16'd0;
        remaining_time <= 4'b0000;
        bit_count <= 3'd0;
        counting <= 1'b0;
        done <= 1'b0;
        count <= 4'b0000; // Don't care during reset
    end else begin
        // State transition logic
        case (state)
            SEARCH: begin
                // Shift in data to detect pattern 1101
                shift_reg <= {shift_reg[2:0], data};
                if (shift_reg == 4'b1101) begin
                    // Pattern matched, transition to LOAD_DELAY
                    state <= LOAD_DELAY;
                    bit_count <= 3'd0; // Reset bit count for delay loading
                end
            end
            
            LOAD_DELAY: begin
                // Shift in the next 4 bits for delay value
                shift_reg <= {shift_reg[2:0], data};
                bit_count <= bit_count + 1;
                if (bit_count == 3'd3) begin
                    // Fix: Ensure delay is loaded after 4 bits
                    delay <= {shift_reg[2:0], data};
                    // Initialize countdown correctly
                    countdown <= ({shift_reg[2:0], data} + 1) * 1000;
                    remaining_time <= {shift_reg[2:0], data};
                    state <= COUNT;
                    bit_count <= 3'd0; // Reset bit count
                end
            end
            
            COUNT: begin
                // Fix: Correct countdown logic
                if (countdown > 0) begin
                    // Decrement countdown
                    countdown <= countdown - 1;
                    // Set counting output
                    counting <= 1'b1;
                    // Update remaining_time every 1000 cycles
                    if (countdown % 1000 == 0 && countdown != 0) begin
                        remaining_time <= remaining_time - 1;
                    end
                    // Drive count output
                    count <= remaining_time;
                end else begin
                    // Countdown finished, transition to WAIT_ACK
                    counting <= 1'b0;
                    done <= 1'b1;
                    state <= WAIT_ACK;
                end
            end
            
            WAIT_ACK: begin
                // Wait for ack signal
                if (ack) begin
                    // Fix: Ensure proper reset to SEARCH
                    done <= 1'b0;
                    state <= SEARCH;
                end
            end
            
            default: state <= SEARCH;
        endcase
    end
end

endmodule