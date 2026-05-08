module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

    // Parameters for state machine
    parameter IDLE = 3'b000;
    parameter DETECT = 3'b001;
    parameter LOAD_DELAY = 3'b010;
    parameter COUNT = 3'b011;
    parameter WAIT_ACK = 3'b100;

    // Registers and wires
    reg [2:0] state, next_state;
    reg [3:0] shift_reg; // For detecting pattern 1101
    reg [3:0] delay_reg; // To store the delay duration
    reg [15:0] count_reg; // To count the required clock cycles

    // State transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Step 3: Reset Logic
            state <= IDLE;
            shift_reg <= 4'b0000;
            delay_reg <= 4'b0000;
            count_reg <= 16'd0;
            count <= 4'b0000;
            counting <= 1'b0;
            done <= 1'b0;
        end else begin
            state <= next_state;
        end
    end

    // Next state logic and output logic
    always @(*) begin
        // Default assignments
        next_state = state;
        counting = 1'b0;
        done = 1'b0;

        case (state)
            // Step 1: IDLE State
            IDLE: begin
                shift_reg = 4'b0000;
                if (!reset)
                    next_state = DETECT;
            end

            // Step 2: DETECT State
            DETECT: begin
                shift_reg = {shift_reg[2:0], data};
                if (shift_reg == 4'b1101) begin
                    next_state = LOAD_DELAY;
                end
            end

            // Step 3: LOAD_DELAY State
            LOAD_DELAY: begin
                delay_reg = {delay_reg[2:0], data};
                if (shift_reg == 4'b0000) begin
                    next_state = COUNT;
                end
            end

            // Step 4: COUNT State
            COUNT: begin
                counting = 1'b1;
                count_reg = (delay_reg + 1) * 1000;
                if (count_reg == 0) begin
                    next_state = WAIT_ACK;
                end else begin
                    count_reg = count_reg - 1;
                    count = count_reg / 1000;
                end
            end

            // Step 5: WAIT_ACK State
            WAIT_ACK: begin
                done = 1'b1;
                if (ack) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule