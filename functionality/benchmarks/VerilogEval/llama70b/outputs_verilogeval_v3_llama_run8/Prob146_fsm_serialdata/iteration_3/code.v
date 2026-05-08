module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte, // Fix: Declare out_byte as output reg instead of output wire
    output reg done // Fix: Declare done as output reg instead of output wire
);

// Step 1: Define the module and its interface
// (already done in the module declaration)

// Step 2: Determine the finite state machine (FSM) states
parameter IDLE = 4'd0;
parameter START_BIT = 4'd1;
parameter DATA_BITS = 4'd2;
parameter STOP_BIT = 4'd3;
parameter ERROR = 4'd4;

reg [3:0] state;
reg [2:0] next_state; // Fix: Change the size of next_state to 3 bits

// Step 3: Implement the FSM state transitions
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        // Reset the next_state variable
        next_state <= 0; // Fix: Initialize next_state to 0
        // Fix: Initialize out_byte and done with default values
        out_byte <= 8'd0;
        done <= 1'b0;
        $display("Reset: state = %d, next_state = %d", state, next_state);
    end else begin
        // Transition from IDLE to START_BIT when in is 0 (start bit)
        if (state == IDLE && in == 0) begin
            state <= START_BIT;
            $display("Start bit detected: state = %d, next_state = %d", state, next_state);
        end
        // Transition from START_BIT to DATA_BITS when in is 1 (first data bit)
        else if (state == START_BIT && in == 1) begin
            state <= DATA_BITS;
            next_state <= 1; // Fix: Initialize next_state to 1
            $display("Data bit detected: state = %d, next_state = %d", state, next_state);
        end
        // Transition from DATA_BITS to STOP_BIT after receiving 8 data bits
        else if (state == DATA_BITS && next_state == 8) begin
            state <= STOP_BIT;
            $display("Stop bit detected: state = %d, next_state = %d", state, next_state);
        end
        // Transition from DATA_BITS to DATA_BITS when receiving data bits
        else if (state == DATA_BITS) begin
            next_state <= next_state + 1; // Fix: Increment next_state
            $display("Data bit received: state = %d, next_state = %d", state, next_state);
        end
        // Transition from STOP_BIT to IDLE when in is 1 (stop bit)
        else if (state == STOP_BIT && in == 1) begin
            state <= IDLE;
            next_state <= 0; // Fix: Reset next_state to 0
            $display("Stop bit detected: state = %d, next_state = %d", state, next_state);
        end
        // Stay in the same state for other cases
        else begin
            state <= state;
        end
    end
end

// Step 4: Implement the data byte collection
reg [7:0] data_byte;
reg [2:0] bit_count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the data byte and bit count
        data_byte <= 8'd0;
        bit_count <= 3'd0;
    end else if (state == DATA_BITS && bit_count < 8) begin
        // Shift the data byte register left by 1 bit on each clock cycle
        data_byte <= {data_byte[6:0], in};
        // Increment the bit count
        bit_count <= bit_count + 1;
    end else if (state == STOP_BIT) begin
        // Reset the bit count
        bit_count <= 3'd0;
    end else if (state == IDLE) begin
        // Reset the data byte
        data_byte <= 8'd0;
    end
end

// Step 5: Implement the output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the output signals
        out_byte <= 8'd0;
        done <= 1'b0;
    end else if (state == STOP_BIT && in == 1) begin
        // Assert done when a complete byte has been received
        done <= 1'b1;
        // Output the collected data byte on out_byte
        out_byte <= data_byte;
        $display("Done: out_byte = %h, done = %b", out_byte, done);
    end else if (state == IDLE) begin
        // Deassert done and reset out_byte
        done <= 1'b0;
        out_byte <= 8'd0;
    end else begin
        // Deassert done for other cases
        done <= 1'b0;
    end
end

// Step 6: Implement the reset logic
// (already done in the always block)

endmodule