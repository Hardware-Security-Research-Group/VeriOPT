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
    typedef enum logic [2:0] {
        IDLE         = 3'b000,
        DETECT_1     = 3'b001,
        DETECT_11    = 3'b010,
        DETECT_110   = 3'b011,
        DETECT_1101  = 3'b100,
        SHIFT        = 3'b101,
        COUNT        = 3'b110,
        DONE         = 3'b111
    } state_t;

    state_t state, next_state;
    reg [2:0] bit_counter;  // Counter for 4-bit shift

    // Combinational logic for state transitions
    always @(*) begin
        // Default assignments
        next_state = state;
        shift_ena = 1'b0;   // Default is to de-assert shift_ena
        counting = 1'b0;    // Default is to de-assert counting
        done = 1'b0;        // Default is to de-assert done

        case (state)
            IDLE: begin
                if (data) next_state = DETECT_1;  // Transition on detecting first '1'
            end

            DETECT_1: begin
                if (data) next_state = DETECT_11;  // Transition on detecting second '1'
                else next_state = IDLE;  // Return to IDLE if pattern breaks
            end

            DETECT_11: begin
                if (!data) next_state = DETECT_110;  // Transition on detecting '0'
                else next_state = IDLE;  // Return to IDLE if pattern breaks
            end

            DETECT_110: begin
                if (data) next_state = DETECT_1101;  // Transition on detecting last '1' of the pattern
                else next_state = IDLE;  // Return to IDLE if pattern breaks
            end

            DETECT_1101: begin
                next_state = SHIFT;  // Transition to SHIFT state
                // Fix: Reset bit_counter when entering SHIFT state
                bit_counter = 3'd0;  // Reset bit_counter
            end

            SHIFT: begin
                shift_ena = 1'b1;  // Assert shift_ena
                if (bit_counter == 3'd3) next_state = COUNT;  // Transition to COUNT after 4 cycles
            end

            COUNT: begin
                counting = 1'b1;  // Assert counting signal
                if (done_counting) next_state = DONE;  // Wait for done_counting signal
            end

            DONE: begin
                done = 1'b1;  // Assert done signal
                if (ack) next_state = IDLE;  // Wait for acknowledgment to return to IDLE
            end

            default: next_state = IDLE;  // Default state transition
        endcase
    end

    // Sequential logic for state and counter updates
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;  // Reset state to IDLE
            bit_counter <= 3'd0;  // Reset bit_counter
        end else begin
            state <= next_state;  // Update state
            if (state == SHIFT) bit_counter <= bit_counter + 1'b1;  // Increment bit_counter in SHIFT state
            else bit_counter <= 3'd0;  // Reset bit_counter in other states
        end
    end

endmodule