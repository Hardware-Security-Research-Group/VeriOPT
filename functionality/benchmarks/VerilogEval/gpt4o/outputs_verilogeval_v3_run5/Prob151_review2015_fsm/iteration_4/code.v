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

// Step 1: State Declaration
// Define states for the FSM
parameter IDLE = 2'b00, 
          SHIFT = 2'b01, 
          COUNT = 2'b10, 
          DONE = 2'b11;

// Step 2: State Registers
reg [1:0] state, next_state;

// Step 3: Pattern Detection
reg [3:0] pattern; // Register to detect 1101 pattern

// Step 6: Shift Counter
reg [2:0] shift_counter; // 3-bit counter for 4 cycles

// Step 4: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        pattern <= 4'b0000;
        shift_counter <= 3'd0;  // Ensure shift_counter resets on reset
    end else begin
        state <= next_state;
        // Shift pattern to detect 1101
        pattern <= {pattern[2:0], data};
    end
end

// Step 5: Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            if (pattern == 4'b1101) begin
                next_state = SHIFT;
            end else begin
                next_state = IDLE;
            end
        end
        SHIFT: begin
            // Ensure shift_counter counts precisely 0 to 3
            if (shift_counter == 3'd3) begin
                next_state = COUNT;
            end else begin
                next_state = SHIFT;
            end
        end
        COUNT: begin
            if (done_counting) begin
                next_state = DONE;
            end else begin
                next_state = COUNT;
            end
        end
        DONE: begin
            if (ack) begin
                next_state = IDLE;
            end else begin
                next_state = DONE;
            end
        end
        default: next_state = IDLE;
    endcase
end

// Step 7: Shift Counter Logic
always @(posedge clk or posedge reset) begin
    if (reset || state != SHIFT) begin // Ensure counter resets outside of SHIFT state
        shift_counter <= 3'd0;
    end else if (state == SHIFT) begin
        shift_counter <= shift_counter + 3'd1;
    end
end

// Step 8: Output Logic
always @(*) begin
    // Default values for outputs
    shift_ena = 0;
    counting = 0;
    done = 0;
    
    case (state)
        SHIFT: shift_ena = 1; // Assert shift_ena in SHIFT state
        COUNT: counting = 1;  // Assert counting in COUNT state
        DONE:  done = 1;      // Assert done in DONE state
    endcase
end

endmodule