// Step 1: Define the module interface
module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states
parameter IDLE = 4'd0,
          START = 4'd1,
          DATA = 4'd2,
          STOP = 4'd3,
          ERROR = 4'd4;

// Define the parameters for the number of data bits (8) and the stop bit value (1)
parameter NUM_DATA_BITS = 8;
parameter STOP_BIT_VALUE = 1;

// Define the registers for the FSM state and data bit counter
reg [3:0] state;
reg [2:0] data_bit_counter;

// Step 3: Implement the FSM logic
always @(posedge clk or negedge reset) begin
    // Step 4: Implement the reset logic
    if (!reset) begin
        state <= IDLE;
        data_bit_counter <= 0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Wait for the start bit
                if (in == 0) begin
                    // Fix: Clear done signal when transitioning from IDLE to START
                    state <= START;
                    done <= 0;
                end
            end
            START: begin
                // Wait for the data bits
                state <= DATA;
                data_bit_counter <= 0;
            end
            DATA: begin
                // Receive the data bits
                data_bit_counter <= data_bit_counter + 1;
                if (data_bit_counter == NUM_DATA_BITS - 1) begin
                    state <= STOP;
                end
            end
            STOP: begin
                // Receive the stop bit
                if (in == STOP_BIT_VALUE) begin
                    // Fix: Reset the data bit counter when transitioning from STOP to IDLE
                    state <= IDLE;
                    done <= 1;
                    data_bit_counter <= 0; // Reset the data bit counter
                end else begin
                    state <= ERROR;
                end
            end
            ERROR: begin
                // Wait for the stop bit
                if (in == STOP_BIT_VALUE) begin
                    // Fix: Reset the data bit counter when transitioning from ERROR to IDLE
                    state <= IDLE;
                    data_bit_counter <= 0; // Reset the data bit counter
                end
            end
        endcase
    end
end

// Step 5: Implement the done signal logic
// No need to clear done signal here, it's already cleared when transitioning from IDLE to START

endmodule