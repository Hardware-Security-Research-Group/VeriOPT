module TopModule (
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 1: Define states using parameters
parameter IDLE = 3'b000;
parameter PATTERN_1 = 3'b001;
parameter PATTERN_11 = 3'b010;
parameter PATTERN_110 = 3'b011;
parameter PATTERN_DETECTED = 3'b100;
parameter SHIFTING = 3'b101;
parameter COUNTING = 3'b110;
parameter DONE = 3'b111;

// Step 2: Declare state register to hold the current state
reg [2:0] current_state, next_state;

// Step 3: Declare a counter for the SHIFTING state
reg [2:0] shift_counter;

// Step 4: State register logic with synchronous reset
always @(posedge clk) begin
    if (reset) begin
        current_state <= IDLE;
    end else begin
        current_state <= next_state;
    end
end

// Step 5: State transition logic
always @(*) begin
    // Default assignments for outputs
    shift_ena = 0;
    counting = 0;
    done = 0;
    next_state = current_state; // Default to remain in the same state

    case (current_state)
        IDLE: begin
            if (data == 1) begin
                next_state = PATTERN_1; // Step 3a: Transition to PATTERN_1
            end
        end
        PATTERN_1: begin
            if (data == 1) begin
                next_state = PATTERN_11; // Step 3b: Transition to PATTERN_11
            end else begin
                next_state = IDLE; // Step 3b: Return to IDLE
            end
        end
        PATTERN_11: begin
            if (data == 0) begin
                next_state = PATTERN_110; // Step 3c: Transition to PATTERN_110
            end else begin
                next_state = IDLE; // Step 3c: Return to IDLE
            end
        end
        PATTERN_110: begin
            if (data == 1) begin
                next_state = PATTERN_DETECTED; // Step 3d: Transition to PATTERN_DETECTED
            end else begin
                next_state = IDLE; // Step 3d: Return to IDLE
            end
        end
        PATTERN_DETECTED: begin
            shift_ena = 1; // Enable shifting
            next_state = SHIFTING; // Step 3e: Transition to SHIFTING
        end
        SHIFTING: begin
            shift_ena = 1; // Continue shifting
            if (shift_counter == 4) begin
                next_state = COUNTING; // Step 3f: Transition to COUNTING after 4 cycles
            end
        end
        COUNTING: begin
            counting = 1; // Assert counting signal
            if (done_counting) begin
                next_state = DONE; // Step 3g: Transition to DONE
            end
        end
        DONE: begin
            done = 1; // Assert done signal
            if (ack) begin
                next_state = IDLE; // Step 3h: Return to IDLE on acknowledgment
            end
        end
    endcase
end

// Step 6: Shift counter logic for SHIFTING state
always @(posedge clk) begin
    if (reset || current_state != SHIFTING) begin
        shift_counter <= 0;
    end else if (shift_ena) begin
        shift_counter <= shift_counter + 1;
    end
end

endmodule