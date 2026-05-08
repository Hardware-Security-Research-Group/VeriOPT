module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Parameter Definitions
parameter IDLE = 3'b000;
parameter PATTERN_DETECT = 3'b001;
parameter LOAD_DELAY = 3'b010;
parameter COUNTING = 3'b011;
parameter DONE = 3'b100;
parameter CYCLE_MULTIPLIER = 1000;

// Registers and Wires
reg [2:0] current_state, next_state;
reg [3:0] pattern_shift_reg, delay_reg;
reg [15:0] cycle_counter;
reg [3:0] remaining_count;
reg [2:0] pattern_count;

// State Machine Implementation
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
    end else begin
        current_state <= next_state;
    end
end

// State Transitions
always @(*) begin
    case (current_state)
        IDLE: begin
            // Initialize registers
            pattern_shift_reg = 4'b0000;
            delay_reg = 4'b0000;
            cycle_counter = 16'd0;
            remaining_count = 4'b0000;
            counting = 1'b0;
            done = 1'b0;
            pattern_count = 3'b000;

            // Transition to PATTERN_DETECT
            next_state = PATTERN_DETECT;
        end

        PATTERN_DETECT: begin
            // Shift in data to detect 1101 pattern
            pattern_shift_reg = {pattern_shift_reg[2:0], data};
            if (pattern_shift_reg == 4'b1101) begin
                pattern_count = 3'b000; // Reset pattern count for delay loading
                next_state = LOAD_DELAY;
            end else begin
                next_state = PATTERN_DETECT;
            end
        end

        LOAD_DELAY: begin
            // Shift in 4 bits for delay
            if (pattern_count < 4) begin
                delay_reg = {delay_reg[2:0], data};
                pattern_count = pattern_count + 1;
                next_state = LOAD_DELAY;
            end else begin
                // Initialize cycle_counter based on delay
                cycle_counter = (delay_reg + 1) * CYCLE_MULTIPLIER;
                remaining_count = delay_reg;
                next_state = COUNTING;
            end
        end

        COUNTING: begin
            // Assert counting output
            counting = 1'b1;
            // Decrement cycle_counter
            if (cycle_counter > 0) begin
                cycle_counter = cycle_counter - 1;
                // Decrement remaining_count every 1000 cycles
                if ((cycle_counter % CYCLE_MULTIPLIER) == 0 && cycle_counter != 0) begin
                    remaining_count = remaining_count - 1;
                end
            end

            // Transition to DONE when counting completes
            if (cycle_counter == 0) begin
                counting = 1'b0;
                next_state = DONE;
            end else begin
                next_state = COUNTING;
            end
        end

        DONE: begin
            // Assert done output
            done = 1'b1;

            // Wait for ack signal to reset to IDLE
            if (ack) begin
                next_state = IDLE;
            end else begin
                next_state = DONE;
            end
        end

        default: begin
            next_state = IDLE;
        end
    endcase
end

// Count Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 4'b0000;
    end else if (current_state == COUNTING) begin
        count <= remaining_count;
    end
end

endmodule