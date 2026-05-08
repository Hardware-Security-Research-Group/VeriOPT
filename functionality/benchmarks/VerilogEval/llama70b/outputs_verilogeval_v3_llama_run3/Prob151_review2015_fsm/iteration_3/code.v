// Define the states of the finite-state machine (Implementation Step 1)
parameter IDLE = 4'd0, PATTERN_DETECTED = 4'd1, SHIFT = 4'd2, COUNTING = 4'd3, DONE = 4'd4;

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

// Define the registers to store the current state and the detected pattern (Implementation Step 1)
reg [3:0] current_state;
reg [3:0] next_state;
reg [3:0] pattern;
reg [1:0] shift_count; // added a new register to keep track of the shift count
reg counting_flag; // added a new register to keep track of the counting flag

// Implement the pattern detection logic (Implementation Step 2)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the current state and pattern (Implementation Step 6)
        current_state <= IDLE;
        pattern <= 4'd0;
        shift_count <= 2'd0; // reset the shift count
        counting_flag <= 1'b0; // reset the counting flag
        shift_ena <= 1'b0; // reset the shift_ena output
        counting <= 1'b0; // reset the counting output
        done <= 1'b0; // reset the done output
    end else begin
        // Transition to the next state based on the current state and input values (Implementation Step 7)
        current_state <= next_state;
        
        // Detect the pattern 1101 from the input data (Implementation Step 2)
        if (current_state == IDLE) begin
            if (data == 1'b1) begin
                pattern <= pattern << 1;
                pattern[0] <= data;
                if (pattern == 4'd13) begin
                    // Transition to the pattern detected state (Implementation Step 2)
                    next_state <= PATTERN_DETECTED;
                end else begin
                    next_state <= IDLE;
                end
            end else begin
                pattern <= 4'd0;
                next_state <= IDLE;
            end
        end else if (current_state == PATTERN_DETECTED) begin
            // Transition to the shift state (Implementation Step 3)
            next_state <= SHIFT;
            shift_count <= 2'd1; // initialize the shift count
        end else if (current_state == SHIFT) begin
            // Assert the shift_ena output for exactly 4 clock cycles (Implementation Step 3)
            if (shift_count == 2'd4) begin
                // Transition to the counting state (Implementation Step 4)
                next_state <= COUNTING;
                counting_flag <= 1'b1; // set the counting flag
                shift_ena <= 1'b0; // deassert the shift_ena output
            end else begin
                // Increment the shift count (Implementation Step 3)
                shift_count <= shift_count + 1'b1;
                next_state <= SHIFT;
                shift_ena <= 1'b1; // assert the shift_ena output
            end
        end else if (current_state == COUNTING) begin
            // Assert the counting output to indicate that the state machine is waiting for the counters to finish counting (Implementation Step 4)
            if (done_counting == 1'b1) begin
                // Transition to the done state (Implementation Step 5)
                next_state <= DONE;
                counting_flag <= 1'b0; // reset the counting flag
            end else begin
                next_state <= COUNTING;
            end
        end else if (current_state == DONE) begin
            // Assert the done output to notify the user that the timer has timed out (Implementation Step 5)
            if (ack == 1'b1) begin
                // Transition to the reset state (Implementation Step 6)
                next_state <= IDLE;
                counting_flag <= 1'b0; // reset the counting flag
                done <= 1'b0; // deassert the done output
            end else begin
                next_state <= DONE;
            end
        end
    end
end

// Implement the output logic for each state (Implementation Step 8)
always @(*) begin
    case (current_state)
        IDLE: begin
            // Reset the output values (Implementation Step 8)
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
        PATTERN_DETECTED: begin
            // Reset the output values (Implementation Step 8)
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
        SHIFT: begin
            // Assert the shift_ena output for exactly 4 clock cycles (Implementation Step 3)
            shift_ena <= 1'b1;
            counting <= 1'b0;
            done <= 1'b0;
        end
        COUNTING: begin
            // Assert the counting output to indicate that the state machine is waiting for the counters to finish counting (Implementation Step 4)
            shift_ena <= 1'b0;
            counting <= 1'b1; // Use 1'b1 instead of counting_flag
            done <= 1'b0;
        end
        DONE: begin
            // Assert the done output to notify the user that the timer has timed out (Implementation Step 5)
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b1;
        end
    endcase
end

endmodule