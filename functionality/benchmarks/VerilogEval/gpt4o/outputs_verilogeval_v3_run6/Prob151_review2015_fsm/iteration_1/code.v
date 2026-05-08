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

    // State encoding
    localparam IDLE  = 2'b00;
    localparam SHIFT = 2'b01;
    localparam COUNT = 2'b10;
    localparam DONE  = 2'b11;

    // Registers to maintain current state and next state
    reg [1:0] state, next_state;

    // Register to detect pattern 1101
    reg [3:0] pattern_reg;

    // Counter to track the 4 cycles during the SHIFT state
    reg [1:0] shift_counter;

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Reset all states and outputs
            state <= IDLE;
            pattern_reg <= 4'b0000;
            shift_counter <= 2'b00;
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end else begin
            // Fix: Update state and pattern register
            state <= next_state;
            if (state == IDLE) begin
                // Fix: Shift in new data when in IDLE state
                pattern_reg <= {pattern_reg[2:0], data};
            end
        end
    end

    // Next State Logic
    always @(*) begin
        // Default next state is the current state
        next_state = state;
        // Default outputs
        shift_ena = 1'b0;
        counting = 1'b0;
        done = 1'b0;

        case (state)
            IDLE: begin
                // Fix: Detect pattern 1101
                if (pattern_reg == 4'b1101) begin
                    next_state = SHIFT;
                end
            end

            SHIFT: begin
                // Fix: Assert shift_ena for 4 cycles
                shift_ena = 1'b1;
                if (shift_counter == 2'b11) begin
                    // After 4 cycles, move to COUNT state
                    next_state = COUNT;
                end
            end

            COUNT: begin
                // Fix: Assert counting until done_counting is high
                counting = 1'b1;
                if (done_counting) begin
                    next_state = DONE;
                end
            end

            DONE: begin
                // Fix: Assert done and wait for ack
                done = 1'b1;
                if (ack) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

    // Shift Counter Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Reset shift_counter
            shift_counter <= 2'b00;
        end else if (state == SHIFT) begin
            // Fix: Increment shift_counter in SHIFT state
            shift_counter <= shift_counter + 1'b1;
        end else begin
            shift_counter <= 2'b00;
        end
    end

endmodule