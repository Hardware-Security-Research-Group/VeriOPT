module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

    // Parameters for states
    parameter IDLE = 3'b000;
    parameter DETECT_1 = 3'b001;
    parameter DETECT_11 = 3'b010;
    parameter DETECT_110 = 3'b011;
    parameter DETECT_1101 = 3'b100;
    parameter LOAD_DELAY = 3'b101;
    parameter COUNTING = 3'b110;
    parameter DONE = 3'b111;

    // Registers for state, delay, countdown, etc.
    reg [2:0] state, next_state;
    reg [3:0] delay_reg;
    reg [15:0] countdown;
    reg [2:0] bit_counter;
    reg [3:0] internal_count;

    // State Machine - Sequential Block
    always @(posedge clk) begin
        if (reset) begin
            // Reset logic
            state <= IDLE;
            delay_reg <= 4'b0000;
            countdown <= 16'b0;
            bit_counter <= 3'b000;
            internal_count <= 4'b0;
        end else begin
            // Transition to next state
            state <= next_state;
        end
    end

    // State Machine - Combinational Block for Next State Logic
    always @(*) begin
        // Default assignments
        next_state = state;
        counting = 1'b0;
        done = 1'b0;

        case (state)
            IDLE: begin
                // Sequence Detection: `1101`
                if (data) next_state = DETECT_1;
            end

            DETECT_1: begin
                if (data) next_state = DETECT_11;
                else next_state = IDLE;
            end

            DETECT_11: begin
                if (!data) next_state = DETECT_110;
                else next_state = IDLE;
            end

            DETECT_110: begin
                if (data) next_state = DETECT_1101;
                else next_state = IDLE;
            end

            DETECT_1101: begin
                // Transition to LOAD_DELAY after detecting `1101`
                if (!data) next_state = LOAD_DELAY;
            end

            LOAD_DELAY: begin
                // Fix Delay Loading Logic
                if (bit_counter < 4) begin
                    delay_reg = {delay_reg[2:0], data};
                    bit_counter = bit_counter + 1;
                end else begin
                    next_state = COUNTING;
                    countdown = (delay_reg + 1) * 1000;
                    bit_counter = 3'b000; // Reset bit counter for next use
                end
            end

            COUNTING: begin
                // Correct Counting Logic
                counting = 1'b1;
                if (countdown == 0) begin
                    next_state = DONE;
                end else begin
                    countdown = countdown - 1;
                    if (countdown % 1000 == 0) begin
                        internal_count = delay_reg - (countdown / 1000);
                    end
                end
            end

            DONE: begin
                // Assert done and wait for ack
                done = 1'b1;
                if (ack) next_state = IDLE;
            end
        endcase
    end

    // Output Logic
    always @(*) begin
        // Update count output during COUNTING state
        if (state == COUNTING) begin
            count = internal_count;
        end else begin
            count = 4'bxxxx; // Don't care
        end
    end

endmodule