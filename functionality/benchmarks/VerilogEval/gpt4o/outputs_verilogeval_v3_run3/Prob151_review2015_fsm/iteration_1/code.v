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

// State Enumeration
parameter IDLE = 3'b000;
parameter SHIFT1 = 3'b001;
parameter SHIFT2 = 3'b010;
parameter SHIFT3 = 3'b011;
parameter SHIFT4 = 3'b100;
parameter COUNT = 3'b101;
parameter DONE = 3'b110;

// Registers to hold the current state and the pattern shift register
reg [2:0] state;
reg [3:0] pattern_shift;

// Implementation Step 2: State Machine Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset handling to ensure all signals are initialized properly
        state <= IDLE;
        pattern_shift <= 4'b0000;
        shift_ena <= 0;
        counting <= 0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Fix: Pattern Detection Logic
                // Shift the data to detect the pattern 1101
                pattern_shift <= {pattern_shift[2:0], data};
                if (pattern_shift == 4'b1101) begin
                    // Transition to SHIFT1 when pattern is detected
                    state <= SHIFT1;
                end
            end
            
            SHIFT1: begin
                // Fix: Assert shift_ena during SHIFT states
                shift_ena <= 1;
                // Transition to next state
                state <= SHIFT2;
            end

            SHIFT2: begin
                // Maintain shift_ena during SHIFT states
                shift_ena <= 1;
                state <= SHIFT3;
            end

            SHIFT3: begin
                // Maintain shift_ena during SHIFT states
                shift_ena <= 1;
                state <= SHIFT4;
            end

            SHIFT4: begin
                // Maintain shift_ena during SHIFT states
                shift_ena <= 1;
                // Transition to COUNT state after SHIFT4
                state <= COUNT;
            end

            COUNT: begin
                // Fix: Assert counting during COUNT state
                shift_ena <= 0; // De-assert shift_ena
                counting <= 1;  // Assert counting
                if (done_counting) begin
                    // Transition to DONE state when counting is done
                    state <= DONE;
                end
            end

            DONE: begin
                // Assert done during DONE state
                counting <= 0; // De-assert counting
                done <= 1;     // Assert done
                if (ack) begin
                    // Transition back to IDLE when ack is received
                    done <= 0;
                    state <= IDLE;
                end
            end

        endcase
    end
end

// Implementation Step 4: Output Logic
always @(state) begin
    // Default output values
    shift_ena = 0;
    counting = 0;
    done = 0;
    case (state)
        SHIFT1, SHIFT2, SHIFT3, SHIFT4: shift_ena = 1;
        COUNT: counting = 1;
        DONE: done = 1;
    endcase
end

endmodule