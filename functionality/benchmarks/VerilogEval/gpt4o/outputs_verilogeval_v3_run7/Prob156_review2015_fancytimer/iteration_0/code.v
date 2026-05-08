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

// Step 1: Define State Machine
// States are defined using parameters above

// Step 2: Initialize and Reset Logic
always @(posedge clk) begin
    if (reset) begin
        // 2a. Reset state and registers
        state <= SEARCH;
        shift_reg <= 4'b0000;
        delay <= 4'b0000;
        countdown <= 16'd0;
        remaining_time <= 4'b0000;
        counting <= 1'b0;
        done <= 1'b0;
        count <= 4'b0000; // Don't care
    end else begin
        // Step 3: Pattern Detection
        case (state)
            SEARCH: begin
                // 3a. Shift in data to detect pattern 1101
                shift_reg <= {shift_reg[2:0], data};
                if (shift_reg == 4'b1101) begin
                    // 3b. Pattern matched, transition to LOAD_DELAY
                    state <= LOAD_DELAY;
                end
            end
            
            LOAD_DELAY: begin
                // 4a. Shift in the next 4 bits for delay value
                shift_reg <= {shift_reg[2:0], data};
                if (shift_reg[3:0] == 4'b0000) begin
                    // 4b. Delay loaded, transition to COUNT
                    delay <= shift_reg;
                    countdown <= (shift_reg + 1) * 1000;
                    remaining_time <= shift_reg;
                    state <= COUNT;
                end
            end
            
            COUNT: begin
                // 5a. Calculate the countdown
                if (countdown > 0) begin
                    // 5b. Decrement countdown
                    countdown <= countdown - 1;
                    // 5c. Set counting output
                    counting <= 1'b1;
                    // 5d. Update remaining_time every 1000 cycles
                    if (countdown % 1000 == 0) begin
                        remaining_time <= remaining_time - 1;
                    end
                    // 7a. Drive count output
                    count <= remaining_time;
                end else begin
                    // 5e. Countdown finished, transition to WAIT_ACK
                    counting <= 1'b0;
                    state <= WAIT_ACK;
                end
            end
            
            WAIT_ACK: begin
                // 6a. Signal done
                done <= 1'b1;
                if (ack) begin
                    // 6b. Wait for ack and reset to SEARCH
                    done <= 1'b0;
                    state <= SEARCH;
                end
            end
            
            default: state <= SEARCH;
        endcase
    end
end

endmodule