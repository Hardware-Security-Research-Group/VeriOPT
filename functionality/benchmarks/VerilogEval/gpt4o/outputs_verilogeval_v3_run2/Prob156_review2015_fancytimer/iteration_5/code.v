module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 1: Define the FSM States
parameter IDLE = 3'b000,
          PATTERN_DETECT = 3'b001,
          LOAD_DELAY = 3'b010,
          COUNT = 3'b011,
          DONE = 3'b100;

// Registers to hold the current and next state
reg [2:0] state, next_state;

// Step 2: Declare Registers for Pattern Detection and Delay
reg [3:0] pattern_reg;
reg [3:0] delay;
reg [15:0] countdown; // Register to count down the clock cycles
reg [2:0] bit_counter; // Counter to track number of bits received

// Step 3: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset all registers
        state <= IDLE;
        pattern_reg <= 4'b0000;
        delay <= 4'b0000;
        countdown <= 16'd0;
        bit_counter <= 3'd0;
        counting <= 1'b0;
        done <= 1'b0;
    end else begin
        state <= next_state;
    end
end

// Step 4: FSM Next State Logic
always @(*) begin
    // Default assignments
    next_state = state;
    case (state)
        IDLE: begin
            // Stay in IDLE until reset is deasserted
            if (!reset) next_state = PATTERN_DETECT;
        end
        PATTERN_DETECT: begin
            // Shift in data to pattern_reg
            pattern_reg = {pattern_reg[2:0], data};
            // Check if pattern 1101 is detected
            if (pattern_reg == 4'b1101) begin
                next_state = LOAD_DELAY;
                bit_counter = 3'd0; // Reset bit counter for delay loading
            end
        end
        LOAD_DELAY: begin
            // Shift in the next 4 bits into delay
            delay = {delay[2:0], data};
            bit_counter = bit_counter + 1;
            // Fix: Correctly handle the bit_counter to ensure it counts all 4 bits
            if (bit_counter == 3'd4) begin // Fix: Transition after 4 bits
                next_state = COUNT;
                // Fix: Initialize countdown with (delay + 1) * 1000
                countdown = (delay + 1) * 16'd1000; // Initialize countdown
            end
        end
        COUNT: begin
            // Fix: Ensure countdown is decremented correctly
            if (countdown > 0) begin
                countdown = countdown - 1;
                count = countdown[15:12]; // Output remaining time
            end 
            // Fix: Transition to DONE when countdown reaches zero
            else begin
                next_state = DONE;
            end
        end
        DONE: begin
            // Wait for ack to transition back to IDLE
            if (ack) begin
                next_state = IDLE;
                done = 1'b0; // Reset done
            end else begin
                done = 1'b1; // Assert done during this state
            end
        end
    endcase
end

// Step 5: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        counting <= 1'b0;
        done <= 1'b0;
        count <= 4'bxxxx; // Don't-care when not counting
    end else begin
        case (state)
            COUNT: begin
                counting <= 1'b1;
                done <= 1'b0;
                count <= countdown[15:12]; // Output remaining time
            end
            DONE: begin
                counting <= 1'b0;
                done <= 1'b1;
                count <= 4'bxxxx; // Don't-care when done
            end
            default: begin
                counting <= 1'b0;
                done <= 1'b0;
                count <= 4'bxxxx; // Don't-care in other states
            end
        endcase
    end
end

endmodule