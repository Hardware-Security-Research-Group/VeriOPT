module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte,
    output reg done
);

// Step 1: Define parameters for the number of data bits (8) and the number of states in the finite state machine
parameter DATA_BITS = 8;
parameter IDLE = 2'd0;
parameter START_BIT_DETECTED = 2'd1;
parameter DATA_BIT_RECEPTION = 2'd2;
parameter STOP_BIT_DETECTION = 2'd3;

// Step 2: Declare registers for the current state, the received data byte, and the output signals (out_byte and done)
reg [1:0] state;
reg [7:0] data_byte;
reg [2:0] data_bit_counter;

// Step 3: Implement the idle state
always @(posedge clk or posedge reset) begin
    // Step 3.1: Define the idle state as the initial state of the finite state machine
    if (reset) begin
        // Fix 1: Reset all registers to their initial values
        state <= IDLE;
        data_byte <= 8'd0;
        data_bit_counter <= 3'd0;
        done <= 1'b0;
        out_byte <= 8'd0; // Fix 2: Reset out_byte signal to its initial value
    end
    else begin
        // Step 3.2: In the idle state, check if the input signal (in) is 0 (start bit)
        case (state)
            IDLE: begin
                if (~in) begin
                    // Step 3.3: If the start bit is detected, transition to the next state (start bit detected)
                    state <= START_BIT_DETECTED;
                end
                else begin
                    // If the input signal is 1, stay in the idle state
                    state <= IDLE;
                end
            end
            // Step 4: Implement the start bit detected state
            START_BIT_DETECTED: begin
                // Step 4.1: In this state, wait for the next clock cycle and check if the input signal (in) is still 0
                if (~in) begin
                    // Step 4.2: If the input signal is still 0, transition to the next state (data bit reception)
                    state <= DATA_BIT_RECEPTION;
                    data_bit_counter <= 3'd0;
                end
                else begin
                    // If the input signal is 1, return to the idle state
                    state <= IDLE;
                end
            end
            // Step 5: Implement the data bit reception state
            DATA_BIT_RECEPTION: begin
                // Step 5.1: In this state, shift the received data byte to the left and add the new data bit (in) to the least significant bit
                data_byte <= {data_byte[6:0], in};
                data_bit_counter <= data_bit_counter + 1'd1;
                // Step 5.2: Decrement a counter to keep track of the number of data bits received
                if (data_bit_counter == 3'd7) begin
                    // Step 5.3: If all 8 data bits have been received, transition to the next state (stop bit detection)
                    state <= STOP_BIT_DETECTION;
                end
            end
            // Step 6: Implement the stop bit detection state
            STOP_BIT_DETECTION: begin
                // Step 6.1: In this state, check if the input signal (in) is 1 (stop bit)
                if (in) begin
                    // Fix 3: Assert the done signal and output the received data byte (out_byte) when the stop bit is detected
                    done <= 1'b1;
                    out_byte <= data_byte;
                    state <= IDLE;
                end
                else begin
                    // Fix 4: Wait until a stop bit (in = 1) is detected before transitioning to the idle state
                    state <= STOP_BIT_DETECTION;
                end
            end
        endcase
    end
end

// Step 7: Assign the done signal to indicate when a byte has been correctly received
always @(posedge clk) begin
    if (~reset) begin
        // Fix 5: Only assert the done signal when the stop bit is detected
        if (state == STOP_BIT_DETECTION && in) begin
            done <= 1'b1;
        end
        else begin
            done <= 1'b0;
        end
    end
    else begin
        // Fix 6: Reset the done signal and out_byte signal when reset is asserted
        done <= 1'b0;
        out_byte <= 8'd0;
    end
end

endmodule