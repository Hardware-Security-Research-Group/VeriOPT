module TopModule(
    input  clk,
    input  in,
    input  reset,
    output reg [7:0] out_byte,
    output reg done
);

// Implementation Step 1: State Machine Design
// Define the states of the finite state machine
parameter IDLE = 2'b00;
parameter RECEIVE = 2'b01;
parameter STOP = 2'b10;

reg [1:0] state; // register to keep track of the current state
reg [7:0] data_byte; // register to store the received data byte
reg [2:0] count; // register to keep track of the number of bits received
reg done_r; // register to handle the done signal

// Implementation Step 2: Start Bit Detection
// In the IDLE state, check if the input in is 0 (start bit)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Implementation Step 5: Reset Logic
        // Reset the state machine and registers when reset is high
        state <= IDLE;
        data_byte <= 8'b0;
        count <= 3'b0;
        out_byte <= 8'b0;
        done <= 1'b0;
        done_r <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // If start bit is detected, transition to RECEIVE state
                if (~in) begin
                    state <= RECEIVE;
                    count <= 3'b1;
                    data_byte[0] <= ~in; // store the least significant bit first
                end else begin
                    state <= IDLE;
                end
            end
            RECEIVE: begin
                // Implementation Step 3: Data Bit Reception
                // Receive 8 data bits and store them in data_byte
                if (count < 8) begin
                    // Fix: Shift the bits to the left and store the new bit
                    data_byte <= {data_byte[6:0], in};
                    count <= count + 1'b1;
                    if (count == 8) begin
                        state <= STOP;
                    end
                end
            end
            STOP: begin
                // Implementation Step 4: Stop Bit Verification
                // Check if the input in is 1 (stop bit)
                if (in) begin
                    // If stop bit is verified, assert done and output out_byte
                    out_byte <= data_byte;
                    // Fix: Use a separate register to handle the done signal
                    done_r <= 1'b1;
                    state <= IDLE;
                    count <= 3'b0; // reset the count register
                end else begin
                    // Fix: If stop bit is not verified, wait until a stop bit is received or reset is asserted
                    if (~in) begin
                        // If start bit is detected again, transition to IDLE state
                        state <= IDLE;
                    end else if (reset) begin
                        // If reset is asserted, transition to IDLE state
                        state <= IDLE;
                    end else begin
                        state <= STOP;
                    end
                end
            end
        endcase
    end
end

// Implementation Step 6: Output Logic
// Output out_byte when done is asserted
always @(posedge clk) begin
    // Fix: Deassert done after one clock cycle
    if (done_r) begin
        done <= 1'b1;
        done_r <= 1'b0;
    end else if (reset) begin
        // Fix: Reset done signal when reset is asserted
        done <= 1'b0;
    end else begin
        done <= 1'b0;
    end
end

endmodule