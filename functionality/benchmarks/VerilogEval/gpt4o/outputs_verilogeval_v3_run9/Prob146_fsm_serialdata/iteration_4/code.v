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

// State Transition Logic
always @(posedge clk or posedge reset) begin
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

// State Machine Logic
always @(*) begin
    // Default next state and outputs
    next_state = state;
    done = 0; // Ensure done is reset unless explicitly set

    case (state)
        IDLE: begin
            // IDLE State Logic: Wait for start bit
            if (in == 0) begin
                next_state = START;
            end
        end

        START: begin
            // START State Logic: Prepare to receive data
            next_state = RECEIVE; // Move to RECEIVE state
            bit_counter = 0; // Reset bit counter
            shift_register = 0; // Clear shift register
        end

        RECEIVE: begin
            // RECEIVE State Logic: Shift in data bits
            shift_register = {in, shift_register[7:1]}; // Shift in LSB first
            bit_counter = bit_counter + 1;
            if (bit_counter == 8) begin // Ensure transition after 8 bits
                next_state = STOP; // Transition to STOP after 8 bits
            end
        end

        STOP: begin
            // STOP State Logic: Check stop bit
            if (in == 1) begin
                out_byte = shift_register; // Load data into out_byte
                done = 1; // Set done to indicate valid output
                next_state = IDLE; // Transition back to IDLE
            end else begin
                // Stay in STOP until stop bit is detected
                next_state = STOP;
            end
        end
    endcase
end

endmodule