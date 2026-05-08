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

// Define states using parameters
parameter IDLE = 3'b000;
parameter PATTERN_1 = 3'b001;
parameter PATTERN_11 = 3'b010;
parameter PATTERN_110 = 3'b011;
parameter PATTERN_DETECTED = 3'b100;
parameter SHIFTING = 3'b101;
parameter COUNTING = 3'b110;
parameter DONE = 3'b111;

// Declare state register and counter
reg [2:0] current_state, next_state;
reg [2:0] shift_counter;

// State register logic with synchronous reset
always @(posedge clk) begin
    if (reset) begin
        current_state <= IDLE;
        shift_counter <= 0; // Ensure shift_counter is reset with state
    end else begin
        current_state <= next_state;
    end
end

// State transition logic
always @(*) begin
    // Default assignments for outputs
    shift_ena = 0;
    counting = 0;
    done = 0;
    next_state = current_state; // Default to remain in the same state

    case (current_state)
        IDLE: begin
            if (data == 1) begin
                next_state = PATTERN_1; // Transition to PATTERN_1
            end
        end
        PATTERN_1: begin
            if (data == 1) begin
                next_state = PATTERN_11; // Transition to PATTERN_11
            end else begin
                next_state = IDLE; // Return to IDLE
            end
        end
        PATTERN_11: begin
            if (data == 0) begin
                next_state = PATTERN_110; // Transition to PATTERN_110
            end else begin
                next_state = IDLE; // Return to IDLE
            end
        end
        PATTERN_110: begin
            if (data == 1) begin
                next_state = PATTERN_DETECTED; // Transition to PATTERN_DETECTED
            end else begin
                next_state = IDLE; // Return to IDLE
            end
        end
        PATTERN_DETECTED: begin
            shift_ena = 1; // Enable shifting
            next_state = SHIFTING; // Transition to SHIFTING
        end
        SHIFTING: begin
            shift_ena = 1; // Continue shifting
            if (shift_counter == 3) begin // Correct cycle count for shift_counter
                next_state = COUNTING; // Transition to COUNTING after 4 cycles
            end
        end
        COUNTING: begin
            counting = 1; // Assert counting signal
            if (done_counting) begin
                next_state = DONE; // Transition to DONE
            end
        end
        DONE: begin
            done = 1; // Assert done signal
            if (ack) begin
                next_state = IDLE; // Return to IDLE on acknowledgment
            end
        end
    endcase
end

// Shift counter logic for SHIFTING state
always @(posedge clk) begin
    if (reset || current_state != SHIFTING) begin
        shift_counter <= 0; // Reset shift_counter when exiting SHIFTING state
    end else if (shift_ena) begin
        shift_counter <= shift_counter + 1;
    end
end

endmodule