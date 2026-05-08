module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

    // Step 1: Define state parameters
    parameter IDLE = 3'b000;
    parameter START = 3'b001;
    parameter DATA = 3'b010;
    parameter STOP = 3'b011;
    parameter ERROR = 3'b100;

    // Step 2: Declare necessary registers
    reg [2:0] state, next_state;
    reg [2:0] data_count;
    reg [7:0] data_byte;

    // Step 2: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset Condition: Initialize state and outputs
            state <= IDLE;
            done <= 0;
            data_byte <= 8'b0;
            data_count <= 3'b0;
        end else begin
            // State transition
            state <= next_state;
        end
    end

    // Step 3: Define state transitions and data handling
    always @(*) begin
        // Default assignments
        next_state = state;
        done = 0;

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
                data_byte[data_count] = in;
                if (data_count == 3'b111) begin
                    next_state = STOP;
                end else begin
                    data_count = data_count + 1;
                end
            end

            STOP: begin
                // STOP State: Verify stop bit
                if (in == 1) begin
                    done = 1;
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

    // Step 4: Assign output logic
    always @(posedge clk) begin
        if (done) begin
            out_byte <= data_byte;
        end
    end

endmodule