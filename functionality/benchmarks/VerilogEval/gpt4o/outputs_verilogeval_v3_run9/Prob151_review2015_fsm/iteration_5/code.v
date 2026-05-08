module TopModule (
    input wire clk,
    input wire reset,
    input wire data,
    input wire done_counting,
    input wire ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Define the states using local parameters
localparam [2:0] IDLE = 3'd0,
                 DETECT1 = 3'd1,
                 DETECT11 = 3'd2,
                 DETECT110 = 3'd3,
                 DETECT1101 = 3'd4,
                 SHIFT = 3'd5,
                 COUNT = 3'd6,
                 DONE = 3'd7;

// State register to hold the current state
reg [2:0] state, next_state;

// Register to count the 4 cycles for shifting
reg [2:0] shift_counter;

// Sequential logic to update the current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the state to IDLE
        state <= IDLE;
        shift_counter <= 3'd4; // Reset counter
    end else begin
        // Update the state to the next state
        state <= next_state;
    end
end

// Combinational logic for state transition and output logic
always @(*) begin
    // Default values for outputs
    shift_ena = 1'b0;
    counting = 1'b0;
    done = 1'b0;
    next_state = state; // Default to stay in the current state

    case (state)
        IDLE: begin
            // Wait for the first '1' in the pattern '1101'
            if (data) begin
                next_state = DETECT1;
            end
        end

        DETECT1: begin
            // Check for the second '1' in the pattern
            if (data) begin
                next_state = DETECT11;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT11: begin
            // Check for the '0' in the pattern
            if (~data) begin
                next_state = DETECT110;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT110: begin
            // Check for the final '1' in the pattern
            if (data) begin
                next_state = DETECT1101;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT1101: begin
            // Pattern detected, initialize shift_counter and transition to SHIFT
            shift_ena = 1'b1;
            shift_counter <= 3'd3; // Initialize counter for 4 cycles
            next_state = SHIFT;
        end

        SHIFT: begin
            // Enable shifting for 4 cycles
            shift_ena = 1'b1;
            if (shift_counter == 3'd0) begin
                next_state = COUNT;
            end else begin
                next_state = SHIFT;
            end
        end

        COUNT: begin
            // Wait for the counters to finish
            counting = 1'b1;
            if (done_counting) begin
                next_state = DONE;
            end
        end

        DONE: begin
            // Notify the user and wait for acknowledgment
            done = 1'b1;
            if (ack) begin
                next_state = IDLE;
            end
        end

        default: begin
            // Transition to IDLE
            next_state = IDLE;
        end
    endcase
end

// Shift counter logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        shift_counter <= 3'd3; // Reset counter
    end else if (state == DETECT1101) begin
        shift_counter <= 3'd3; // Initialize counter for SHIFT state
    end else if (state == SHIFT && shift_counter > 0) begin
        shift_counter <= shift_counter - 1; // Decrement counter in SHIFT state
    end
end

endmodule