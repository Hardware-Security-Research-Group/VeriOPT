module TopModule (
    input  wire clk,
    input  wire reset,
    input  wire data,
    input  wire done_counting,
    input  wire ack,
    output reg  shift_ena,
    output reg  counting,
    output reg  done
);

// State declaration
typedef enum reg [2:0] {
    IDLE,              // Initial state, searching for 1101
    PATTERN_DETECTED,  // Pattern 1101 detected
    SHIFTING,          // Shifting 4 more bits
    COUNTING,          // Waiting for counters to finish
    DONE               // Timer done, waiting for ack
} state_t;

// Registers
reg [3:0] pattern_reg;      // Shift register for pattern detection
reg [2:0] shift_counter;    // Counter for shift enable duration
state_t state, next_state;  // Current and next state

// State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;  // On reset, go to IDLE state
        // Reset pattern register and shift counter
        pattern_reg <= 4'b0000;
        shift_counter <= 0;
    end else begin
        state <= next_state;  // Update state
    end
end

// Next State Logic and Output Control
always @(*) begin
    // Default values for outputs
    next_state = state;
    shift_ena = 0;
    counting = 0;
    done = 0;

    case (state)
        // IDLE state: Looking for the 1101 pattern
        IDLE: begin
            pattern_reg = {pattern_reg[2:0], data};  // Shift in new data bit
            if (pattern_reg == 4'b1101) begin
                next_state = PATTERN_DETECTED;  // Pattern detected
            end
        end

        // PATTERN_DETECTED state: Transition to SHIFTING
        PATTERN_DETECTED: begin
            next_state = SHIFTING;
            shift_counter = 0;  // Initialize shift counter
        end

        // SHIFTING state: Enable shift for 4 cycles
        SHIFTING: begin
            shift_ena = 1;  // Enable shift signal
            if (shift_counter < 3) begin  // Fix: Use < 3 to ensure 4 cycles (0 to 3)
                shift_counter = shift_counter + 1;
            end else begin
                next_state = COUNTING;  // After 4 shifts, go to COUNTING
            end
        end

        // COUNTING state: Wait for done_counting signal
        COUNTING: begin
            counting = 1;  // Assert counting signal
            if (done_counting) begin
                next_state = DONE;  // When counting is done, go to DONE
            end
        end

        // DONE state: Notify user and wait for ack
        DONE: begin
            done = 1;  // Assert done signal
            if (ack) begin
                next_state = IDLE;  // On ack, go back to IDLE
            end
        end
    endcase
end

endmodule