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
    reg [2:0] bit_counter; // To count bits loaded into delay_reg

    // State transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Reset logic
            state <= IDLE;
            shift_reg <= 4'b0000;
            delay_reg <= 4'b0000;
            count_reg <= 16'd0;
            count <= 4'b0000;
            counting <= 1'b0;
            done <= 1'b0;
            bit_counter <= 3'd0;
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
            // IDLE State: Wait for reset release
            IDLE: begin
                if (!reset) begin
                    next_state = DETECT;
                end
            end

            // DETECT State: Detect the "1101" pattern
            DETECT: begin
                shift_reg = {shift_reg[2:0], data};
                if (shift_reg == 4'b1101) begin
                    next_state = LOAD_DELAY;
                    bit_counter = 3'd0; // Reset bit counter for delay loading
                end
            end

            // LOAD_DELAY State: Load 4 bits into delay_reg
            LOAD_DELAY: begin
                delay_reg = {delay_reg[2:0], data}; 
                bit_counter = bit_counter + 1;
                if (bit_counter == 3'd4) begin // Check if 4 bits loaded
                    next_state = COUNT;
                    count_reg = (delay_reg + 1) * 1000; // Calculate total cycles
                end
            end

            // COUNT State: Count down for the specified duration
            COUNT: begin
                counting = 1'b1;
                if (count_reg == 0) begin
                    next_state = WAIT_ACK;
                end else begin
                    count = count_reg / 1000; // Calculate remaining time
                    count_reg = count_reg - 1;
                end
            end

            // WAIT_ACK State: Wait for acknowledgment
            WAIT_ACK: begin
                done = 1'b1;
                if (ack) begin
                    next_state = IDLE;
                end
            end
        endcase
    end

endmodule