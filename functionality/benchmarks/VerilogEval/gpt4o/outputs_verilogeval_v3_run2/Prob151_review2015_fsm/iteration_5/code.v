module TopModule(
    input wire clk,
    input wire reset,
    input wire data,
    input wire done_counting,
    input wire ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// State parameters
localparam IDLE = 3'd0;
localparam PATTERN_DETECTED = 3'd1;
localparam SHIFTING = 3'd2;
localparam COUNTING = 3'd3;
localparam DONE = 3'd4;

// Registers for state and next state
reg [2:0] state, next_state;

// Register for pattern detection
reg [3:0] pattern_shift_reg;

// Counter for shift cycles
reg [1:0] shift_count; // Adjusted to 2 bits since we only need to count to 3

// Sequential logic for state transition
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE; // Reset state to IDLE
        pattern_shift_reg <= 4'b0; // Reset pattern shift register
        shift_count <= 0; // Reset shift count
    end else begin
        state <= next_state; // Transition to next state
    end
end

// Combinational logic for next state and output logic
always @(*) begin
    // Default values
    next_state = state;
    shift_ena = 0; // Default to 0
    counting = 0; // Default to 0
    done = 0; // Default to 0

    case (state)
        IDLE: begin
            // Pattern detection logic
            pattern_shift_reg = {pattern_shift_reg[2:0], data};
            if (pattern_shift_reg == 4'b1101) begin
                next_state = PATTERN_DETECTED; // Transition when pattern is detected
            end else begin
                next_state = IDLE; // Remain in IDLE if pattern is not detected
            end
        end

        PATTERN_DETECTED: begin
            next_state = SHIFTING; // Transition to SHIFTING state
        end

        SHIFTING: begin
            shift_ena = 1; // Assert shift_ena for shifting
            if (shift_count == 2'd3) begin // Corrected to 2'd3 since shift_count is 2 bits
                next_state = COUNTING; // After 4 cycles, move to COUNTING state
            end else begin
                next_state = SHIFTING; // Remain in SHIFTING until count reaches 4
            end
        end

        COUNTING: begin
            counting = 1; // Assert counting while waiting for done_counting
            if (done_counting) begin
                next_state = DONE; // Move to DONE state when counting is done
            end else begin
                next_state = COUNTING; // Remain in COUNTING if not done
            end
        end

        DONE: begin
            done = 1; // Assert done to notify user
            if (ack) begin
                next_state = IDLE; // Wait for ack, then return to IDLE
            end else begin
                next_state = DONE; // Remain in DONE if not acknowledged
            end
        end
    endcase
end

// Logic to handle the shift counter
always @(posedge clk or posedge reset) begin
    if (reset) begin
        shift_count <= 0; // Reset shift count
    end else if (state == SHIFTING) begin
        shift_count <= shift_count + 1; // Increment shift count in SHIFTING state
    end else begin
        shift_count <= 0; // Reset shift count when not in SHIFTING state
    end
end

endmodule