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
reg [9:0] cycle_count; // To count 1000 cycles for each delay step
reg pattern_detected; // To indicate pattern detection

// Step 3: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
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
                next_state = COUNTING;
            end
        end
        COUNTING: begin
            counting = 1;
            if (cycle_count == 0) begin
                if (count == 0) begin
                    next_state = DONE;
                end else begin
                    count = count - 1;
                    cycle_count = 1000;
                end
            end else begin
                cycle_count = cycle_count - 1;
            end
        end
        DONE: begin
            counting = 0;
            done = 1;
            if (ack) begin
                next_state = IDLE;
            end
        end
    endcase
end

// Step 5: Reset and Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 4'b0000;
        cycle_count <= 10'b0000000000;
        shift_reg <= 4'b0000;
        delay <= 4'b0000;
    end else if (state == COUNTING) begin
        // Initialize count and cycle_count based on delay
        count <= delay;
        cycle_count <= 1000;
    end else if (state != COUNTING) begin
        count <= 4'bxxxx; // Set count to don't-care when not counting
    end
end

endmodule