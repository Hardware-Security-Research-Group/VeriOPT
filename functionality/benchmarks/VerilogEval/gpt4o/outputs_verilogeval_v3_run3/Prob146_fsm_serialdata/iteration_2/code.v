module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

    // State definitions
    parameter IDLE = 3'b000;
    parameter START = 3'b001;
    parameter DATA = 3'b010;
    parameter STOP = 3'b011;
    parameter ERROR = 3'b100;

    // Registers for FSM and data handling
    reg [2:0] state, next_state;
    reg [2:0] data_count;
    reg [7:0] data_byte;
    reg done_next; // Temporary register for done signal logic

    // State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Fix: Reset Condition - Ensure all registers are initialized
            state <= IDLE;
            done <= 0;
            data_byte <= 8'b0;
            data_count <= 3'b0;
        end else begin
            // State transition
            state <= next_state;
            done <= done_next; // Update done signal
        end
    end

    // Define state transitions and data handling
    always @(*) begin
        // Default assignments
        next_state = state;
        done_next = 0;

        case (state)
            IDLE: begin
                // IDLE State: Wait for start bit
                if (in == 0) begin
                    next_state = START;
                end
            end

            START: begin
                // START State: Confirm start bit
                if (in == 0) begin
                    next_state = DATA;
                    data_count = 0;
                end else begin
                    next_state = ERROR;
                end
            end

            DATA: begin
                // DATA State: Shift in data bits
                data_byte = {in, data_byte[7:1]}; // Fix: Correct bit order for LSB first
                if (data_count == 3'b111) begin
                    next_state = STOP;
                end
                data_count = data_count + 1;
            end

            STOP: begin
                // STOP State: Verify stop bit
                if (in == 1) begin
                    done_next = 1; // Fix: Assert done for one cycle
                    out_byte = data_byte; // Ensure out_byte is updated here
                    next_state = IDLE;
                end else begin
                    next_state = ERROR;
                end
            end

            ERROR: begin
                // ERROR State: Wait for idle line
                if (in == 1) begin
                    next_state = IDLE;
                end
            end
        endcase
    end
endmodule