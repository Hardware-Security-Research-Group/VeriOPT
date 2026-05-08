module TopModule (
    input wire clk,
    input wire reset,
    input wire in,
    output reg [7:0] out_byte,
    output reg done
);

// State encoding
parameter IDLE = 2'b00;
parameter START = 2'b01;
parameter RECEIVE = 2'b10;
parameter STOP = 2'b11;

// Registers and Wires
reg [1:0] state, next_state;
reg [3:0] bit_counter;
reg [7:0] shift_register;

// Step 3: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset logic: Initialize to IDLE state and clear registers
        state <= IDLE;
        done <= 0;
        bit_counter <= 0;
        shift_register <= 0;
    end else begin
        // State transition
        state <= next_state;
    end
end

// Step 2: State Machine Logic
always @(*) begin
    // Default next state and outputs
    next_state = state;
    done = 0;

    case (state)
        IDLE: begin
            // IDLE State Logic: Wait for start bit
            if (in == 0) begin
                next_state = START;
            end
        end

        START: begin
            // START State Logic: Prepare to receive data
            next_state = RECEIVE;
            bit_counter = 0;
            shift_register = 0;
        end

        RECEIVE: begin
            // RECEIVE State Logic: Shift in data bits
            shift_register = {in, shift_register[7:1]};
            bit_counter = bit_counter + 1;
            if (bit_counter == 8) begin
                next_state = STOP;
            end
        end

        STOP: begin
            // STOP State Logic: Check stop bit
            if (in == 1) begin
                out_byte = shift_register;
                done = 1;
                next_state = IDLE;
            end else begin
                // Wait in STOP until stop bit is detected
                next_state = STOP;
            end
        end
    endcase
end

endmodule