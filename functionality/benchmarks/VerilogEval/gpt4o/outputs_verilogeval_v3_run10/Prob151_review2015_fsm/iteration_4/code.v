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

// Step 1: Define FSM States
parameter IDLE = 3'd0;
parameter DETECT_1 = 3'd1;
parameter DETECT_11 = 3'd2;
parameter DETECT_110 = 3'd3;
parameter DETECT_1101 = 3'd4;
parameter SHIFT = 3'd5;
parameter COUNT = 3'd6;
parameter NOTIFY = 3'd7;

// Step 2: Declare State Register
reg [2:0] state, next_state;

// Step 3: Pattern Detection Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// Step 4: Next State Logic
always @(*) begin
    // Default assignments
    shift_ena = 0;
    counting = 0;
    done = 0;
    next_state = state;

    case (state)
        // Searching for "1101" pattern
        IDLE: begin
            if (data == 1) begin
                next_state = DETECT_1;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT_1: begin
            if (data == 1) begin
                next_state = DETECT_11;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT_11: begin
            if (data == 0) begin
                next_state = DETECT_110;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT_110: begin
            if (data == 1) begin
                next_state = DETECT_1101;
            end else begin
                next_state = IDLE;
            end
        end

        DETECT_1101: begin
            next_state = SHIFT;
        end

        // Step 5: Shift state, assert shift_ena for 4 cycles
        SHIFT: begin
            shift_ena = 1;
            if (shift_counter == 3'd3) begin // Fix: Ensure 4 cycles are completed
                next_state = COUNT;
            end
        end

        // Step 6: Counting state, assert counting signal
        COUNT: begin
            counting = 1;
            if (done_counting) begin
                next_state = NOTIFY;
            end
        end

        // Step 7: Notify state, assert done signal
        NOTIFY: begin
            done = 1;
            if (ack) begin
                next_state = IDLE;
            end
        end

        default: next_state = IDLE;
    endcase
end

// Step 8: Shift Counter Logic
reg [2:0] shift_counter;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        shift_counter <= 3'd0;
    end else if (state == SHIFT) begin
        shift_counter <= shift_counter + 1;
    end else begin
        shift_counter <= 3'd0; // Reset counter when not in SHIFT state
    end
end

endmodule