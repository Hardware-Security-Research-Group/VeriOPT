// Step 1: Define the module and its interface
module TopModule(
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    // Fix: Declare shift_ena, counting, and done as output registers
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Determine the states of the finite-state machine
parameter IDLE = 4'd0, SHIFT = 4'd1, COUNTING = 4'd2, DONE = 4'd3, ACK = 4'd4;
reg [3:0] state;
// Fix: Initialize the state register to a default value
initial state = IDLE;

// Step 3: Implement the idle state
// Fix: Declare pattern as an 8-bit register to avoid truncation warning
reg [7:0] pattern;
always @(posedge clk) begin
    // Step 3: Detect the start pattern (1101) on the data input pin
    if (reset) begin
        pattern <= 8'd0;
    end else if (state == IDLE) begin
        pattern <= {pattern[6:0], data};
        if (pattern == 8'd13) begin
            // Step 3: Transition to the shift state when the pattern is detected
            state <= SHIFT;
        end
    end
end

// Step 4: Implement the shift state
// Fix: Initialize the shift_count register to a default value
reg [1:0] shift_count = 2'd0;
always @(posedge clk) begin
    // Step 4: Shift in 4 more bits to determine the duration
    if (state == SHIFT) begin
        shift_count <= shift_count + 1'd1;
        if (shift_count == 2'd4) begin
            // Step 4: Transition to the counting state after 4 clock cycles
            state <= COUNTING;
            shift_count <= 2'd0;
        end
    end
end

// Step 5: Implement the counting state
always @(posedge clk) begin
    // Step 5: Wait for the input done_counting to be high
    if (state == COUNTING && done_counting) begin
        // Step 5: Transition to the done state when done_counting is high
        state <= DONE;
    end
end

// Step 6: Implement the done state
always @(posedge clk) begin
    // Step 6: Wait for the input ack to be high
    if (state == DONE && ack) begin
        // Step 6: Transition to the idle state when ack is high
        state <= IDLE;
    end
end

// Step 7: Implement the reset logic
always @(posedge clk) begin
    // Step 7: Use a synchronous reset to reset the state machine to the idle state
    if (reset) begin
        state <= IDLE;
        shift_ena <= 1'd0;
        counting <= 1'd0;
        done <= 1'd0;
    end
end

// Step 8: Define the output signals
always @(posedge clk) begin
    // Step 8: Define the output signals based on the current state
    case (state)
        IDLE: begin
            shift_ena <= 1'd0;
            counting <= 1'd0;
            done <= 1'd0;
        end
        SHIFT: begin
            shift_ena <= 1'd1;
            counting <= 1'd0;
            done <= 1'd0;
        end
        COUNTING: begin
            shift_ena <= 1'd0;
            counting <= 1'd1;
            done <= 1'd0;
        end
        DONE: begin
            shift_ena <= 1'd0;
            counting <= 1'd0;
            done <= 1'd1;
        end
        default: begin
            shift_ena <= 1'd0;
            counting <= 1'd0;
            done <= 1'd0;
        end
    endcase
end

// Add debug statements
always @(posedge clk) begin
    $display("State: %d, shift_ena: %d, counting: %d, done: %d", state, shift_ena, counting, done);
end

endmodule