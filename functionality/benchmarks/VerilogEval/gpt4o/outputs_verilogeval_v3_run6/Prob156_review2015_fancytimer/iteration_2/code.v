module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// State Definitions
typedef enum reg [2:0] {
    IDLE = 3'b000,
    READ_PATTERN = 3'b001,
    READ_DELAY = 3'b010,
    COUNTING = 3'b011,
    DONE = 3'b100
} state_t;

// Registers and Wires
reg [2:0] state, next_state;
reg [3:0] shift_reg; // To shift in data for pattern and delay
reg [3:0] delay;     // To store the delay value
reg [13:0] total_cycles; // Total cycles to count
reg [9:0] cycle_count;   // To count 1000 cycles for each delay step
reg pattern_detected;    // To indicate pattern detection

// Step 3: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Initialize state and all registers on reset
        state <= IDLE;
        count <= 4'b0000;
        cycle_count <= 10'b0000000000;
        total_cycles <= 14'b0;
        delay <= 4'b0000;
        counting <= 0;
        done <= 0;
    end else begin
        state <= next_state;
        if (state == COUNTING) begin
            // Fix: Adjust cycle counting and delay logic
            if (cycle_count == 0) begin
                if (total_cycles == 0) begin
                    next_state = DONE;
                end else begin
                    total_cycles <= total_cycles - 1;
                    cycle_count <= 999; // Reset cycle_count to 999 for next countdown step
                end
            end else begin
                cycle_count <= cycle_count - 1;
            end
        end
    end
end

// Step 4: Pattern Detection Logic
always @(*) begin
    next_state = state; // Default to current state
    case (state)
        IDLE: begin
            // Reset all outputs and registers
            counting = 0;
            done = 0;
            shift_reg = 4'b0000;
            pattern_detected = 0;
            if (data == 1'b1) begin
                next_state = READ_PATTERN;
            end
        end
        READ_PATTERN: begin
            shift_reg = {shift_reg[2:0], data}; // Shift in data
            if (shift_reg == 4'b1101) begin
                pattern_detected = 1;
                next_state = READ_DELAY;
            end
        end
        READ_DELAY: begin
            if (pattern_detected) begin
                shift_reg = {shift_reg[2:0], data}; // Shift in next 4 bits
                delay = shift_reg;
                total_cycles = (delay + 1) * 1000; // Calculate total cycles to count
                count = delay; // Initialize count with delay value
                cycle_count = 1000; // Initialize cycle_count for counting 1000 cycles
                next_state = COUNTING;
            end
        end
        COUNTING: begin
            counting = 1; // Assert counting signal during COUNTING state
        end
        DONE: begin
            counting = 0; // Deassert counting signal
            done = 1; // Assert done signal
            if (ack) begin
                next_state = IDLE; // Transition back to IDLE on ack
            end
        end
    endcase
end

endmodule