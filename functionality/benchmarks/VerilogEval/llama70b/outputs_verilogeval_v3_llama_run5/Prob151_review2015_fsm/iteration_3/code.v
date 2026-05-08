module TopModule(
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 1: Declare the module and its interfaces
// Module TopModule declared with input and output ports

// Step 2: Define the states of the finite-state machine
parameter IDLE = 2'd0;
parameter SHIFT = 2'd1;
parameter COUNTING = 2'd2;
parameter DONE = 2'd3;

reg [1:0] state, next_state;
reg [3:0] shift_counter; // counter to shift in 4 more bits
reg [3:0] pattern_detector; // register to detect the 1101 pattern

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic
        state <= IDLE;
        pattern_detector <= 4'd0;
        shift_counter <= 4'd0;
        shift_ena <= 1'b0; // Fix: Initialize shift_ena to 0 in reset state
        counting <= 1'b0; // Fix: Initialize counting to 0 in reset state
        done <= 1'b0; // Fix: Initialize done to 0 in reset state
        next_state <= IDLE; // Fix: Set next_state to IDLE in reset state
    end else begin
        state <= next_state;
        pattern_detector <= {data, pattern_detector[3:1]}; // shift in the data bit
        // Fix: Correctly implement the shift_ena output logic
        if (state == IDLE && pattern_detector == 4'd13) begin
            // Fix: Transition to SHIFT state when pattern is detected
            next_state <= SHIFT;
            shift_ena <= 1'b1; // Fix: Assert shift_ena in SHIFT state
            shift_counter <= 4'd1;
        end else if (state == SHIFT) begin
            if (shift_counter == 4'd4) begin
                // Fix: Transition to COUNTING state after 4 clock cycles
                next_state <= COUNTING;
                shift_ena <= 1'b0; // Fix: Deassert shift_ena in COUNTING state
            end else begin
                next_state <= SHIFT;
                shift_ena <= 1'b1; // Fix: Assert shift_ena in SHIFT state
                shift_counter <= shift_counter + 1'b1;
            end
        end else if (state == COUNTING) begin
            if (done_counting) begin
                // Fix: Transition to DONE state when counting is done
                next_state <= DONE;
            end else begin
                next_state <= COUNTING;
            end
        end else if (state == DONE) begin
            if (ack) begin
                // Fix: Transition to IDLE state when ack is received
                next_state <= IDLE;
            end else begin
                next_state <= DONE;
            end
        end else begin
            // Fix: Handle unexpected states
            next_state <= IDLE;
        end
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (state)
        IDLE: begin
            // Fix: Set counting and done to 0 in IDLE state
            counting <= 1'b0;
            done <= 1'b0;
        end
        SHIFT: begin
            // Fix: Set counting to 0 in SHIFT state
            counting <= 1'b0;
            done <= 1'b0;
        end
        COUNTING: begin
            // Fix: Set counting to 1 in COUNTING state
            counting <= 1'b1;
            done <= 1'b0;
        end
        DONE: begin
            // Fix: Set counting to 0 and done to 1 in DONE state
            counting <= 1'b0;
            done <= 1'b1;
        end
        default: begin
            // Fix: Handle unexpected states
            counting <= 1'b0;
            done <= 1'b0;
        end
    endcase
end

endmodule