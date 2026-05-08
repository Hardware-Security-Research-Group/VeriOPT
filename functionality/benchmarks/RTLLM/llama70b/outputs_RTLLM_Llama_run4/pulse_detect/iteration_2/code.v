// Step 1: Declare the module pulse_detect with input and output ports as specified in the ports statement
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
reg [1:0] state;
reg [2:0] counter; // counter to track the number of clock cycles since the last pulse

// Step 3: Implement the state machine to detect pulse
// Fix: Correctly implement the state machine to detect a pulse
always @(posedge clk or negedge rst_n) begin
    // Step 4: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0, indicating no pulse
    if (~rst_n) begin
        state <= 2'b00; // Fix: Initialize state to 2'b00 in reset condition
        counter <= 3'b000; // Fix: Initialize counter to 3'b000 in reset condition
        data_out <= 0; // Fix: Initialize data_out to 0 in reset condition
    end else begin
        case (state)
            2'b00: begin
                // Step 5: If data_in is 1, transition to state 2'b01
                if (data_in == 1) begin
                    state <= 2'b01; // Fix: Transition to state 2'b01 when data_in is 1
                    counter <= 3'b001; // Fix: Reset counter to 3'b001 when transitioning to state 2'b01
                end else begin
                    state <= 2'b00; // Fix: Stay in state 2'b00 when data_in is 0
                end
            end
            2'b01: begin
                // Step 6: If data_in is 0, transition to state 2'b10
                if (data_in == 0) begin
                    state <= 2'b10; // Fix: Transition to state 2'b10 when data_in is 0
                    counter <= 3'b001; // Fix: Reset counter to 3'b001 when transitioning to state 2'b10
                end else begin
                    state <= 2'b01; // Fix: Stay in state 2'b01 when data_in is 1
                end
            end
            2'b10: begin
                // Step 7: If data_in is 1, transition back to state 2'b01
                if (data_in == 1) begin
                    state <= 2'b01; // Fix: Transition back to state 2'b01 when data_in is 1
                    counter <= 3'b001; // Fix: Reset counter to 3'b001 when transitioning back to state 2'b01
                end else if (counter == 3'b111) begin
                    // Step 8: If the counter reaches 3'b111, set data_out to 1 and transition to state 2'b00
                    state <= 2'b00; // Fix: Transition to state 2'b00 when counter reaches 3'b111
                    counter <= 3'b000; // Fix: Reset counter to 3'b000 when transitioning to state 2'b00
                    data_out <= 1; // Fix: Set data_out to 1 when counter reaches 3'b111
                end else begin
                    // Step 9: Increment the counter and stay in state 2'b10
                    counter <= counter + 1'b1; // Fix: Increment counter when staying in state 2'b10
                    state <= 2'b10; // Fix: Stay in state 2'b10 when counter is not 3'b111
                end
            end
        endcase
    end
end

// Step 10: Reset data_out to 0 when not in the pulse detection state
always @(posedge clk) begin
    // Fix: Reset data_out to 0 when not in the pulse detection state
    if (state == 2'b00 && counter == 3'b000) begin
        data_out <= 0; // Fix: Reset data_out to 0 when in state 2'b00 and counter is 3'b000
    end
end

endmodule