module TopModule(
    input clk,
    input reset,
    input in,
    output reg done
);

// Step 1: Define the Module Interface
// Module name is TopModule with specified input and output ports

// Step 2: Identify the States of the Finite State Machine (FSM)
parameter IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3, ERROR = 2'd4;
reg [1:0] state;

// Step 3: Implement the State Transitions
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // IDLE to START: when in is 0 (start bit detected)
                if (!in) begin
                    state <= START;
                end else begin
                    state <= IDLE;
                end
            end
            START: begin
                // START to DATA: when in is 1 (data bit detected)
                state <= DATA;
            end
            DATA: begin
                // DATA to STOP: after 8 data bits have been received
                // We will use a counter to keep track of the number of data bits received
                reg [2:0] data_counter;
                always @(posedge clk) begin
                    if (state == DATA) begin
                        if (data_counter == 8'd7) begin
                            state <= STOP;
                        end else begin
                            data_counter <= data_counter + 1'd1;
                        end
                    end else begin
                        data_counter <= 0;
                    end
                end
            end
            STOP: begin
                // STOP to IDLE: when in is 1 (stop bit verified)
                if (in) begin
                    state <= IDLE;
                    done <= 1; // Set done to 1 when a byte has been correctly received
                end else begin
                    // STOP to ERROR: when in is 0 (stop bit not verified)
                    state <= ERROR;
                end
            end
            ERROR: begin
                // ERROR to IDLE: when in is 1 (stop bit detected)
                if (in) begin
                    state <= IDLE;
                end else begin
                    state <= ERROR;
                end
            end
        endcase
    end
end

// Step 4: Implement the Byte Reception Logic
// We will use a register to store the received data bits
reg [7:0] data_register;
always @(posedge clk) begin
    if (state == DATA) begin
        // Shift the data register to the left and add the new data bit
        data_register <= {data_register[6:0], in};
    end else begin
        data_register <= 0;
    end
end

// Step 5: Implement the Output Signal
// Set done to 1 when a byte has been correctly received
// We have already implemented this in the state transition logic

// Step 6: Implement the Reset Logic
// Reset the FSM to the IDLE state when reset is 1
// We have already implemented this in the state transition logic

endmodule