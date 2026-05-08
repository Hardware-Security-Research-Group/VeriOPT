// Step 1: Declare the module pulse_detect with input and output ports as specified in the ports statement
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
reg [1:0] state;
reg [1:0] prev_state; // Fix: Added prev_state to track the previous state
reg prev_data_in; // Fix: Added prev_data_in to track the previous value of data_in
reg [2:0] counter; // Fix: Added counter to track the number of clock cycles since the last pulse

// Step 3: Implement the state machine to detect pulse
// Fix: Correctly implement the state machine to detect a pulse within 3 clock cycles
always @(posedge clk or negedge rst_n) begin
    // Step 4: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0, indicating no pulse
    if (~rst_n) begin
        state <= 2'b00; // Fix: Initialize state to 2'b00 in reset condition
        prev_state <= 2'b00; // Fix: Initialize prev_state to 2'b00 in reset condition
        prev_data_in <= 0; // Fix: Initialize prev_data_in to 0 in reset condition
        counter <= 3'b000; // Fix: Initialize counter to 3'b000 in reset condition
        data_out <= 0; // Fix: Initialize data_out to 0 in reset condition
    end else begin
        case (state)
            2'b00: begin
                // Step 5: If data_in is 1 and prev_data_in is 0, transition to state 2'b01
                if (data_in == 1 && prev_data_in == 0) begin
                    state <= 2'b01; // Fix: Transition to state 2'b01 when data_in is 1 and prev_data_in is 0
                    counter <= 3'b001; // Fix: Reset counter to 3'b001 when transitioning to state 2'b01
                end else begin
                    state <= 2'b00; // Fix: Stay in state 2'b00 when data_in is not 1 or prev_data_in is not 0
                end
            end
            2'b01: begin
                // Step 6: If data_in is 0 and prev_data_in is 1, transition to state 2'b10
                if (data_in == 0 && prev_data_in == 1) begin
                    state <= 2'b10; // Fix: Transition to state 2'b10 when data_in is 0 and prev_data_in is 1
                    counter <= 3'b001; // Fix: Reset counter to 3'b001 when transitioning to state 2'b10
                end else if (data_in == 1 && prev_data_in == 1) begin
                    state <= 2'b01; // Fix: Stay in state 2'b01 when data_in is 1 and prev_data_in is 1
                end else begin
                    state <= 2'b00; // Fix: Transition to state 2'b00 when data_in is not 1 or prev_data_in is not 1
                end
            end
            2'b10: begin
                // Step 7: If counter reaches 3'b111, set data_out to 1 and transition to state 2'b00
                if (counter == 3'b111) begin
                    state <= 2'b00; // Fix: Transition to state 2'b00 when counter reaches 3'b111
                    counter <= 3'b000; // Fix: Reset counter to 3'b000 when transitioning to state 2'b00
                    data_out <= 1; // Fix: Set data_out to 1 when counter reaches 3'b111
                end else begin
                    counter <= counter + 1'b1; // Fix: Increment counter when staying in state 2'b10
                    state <= 2'b10; // Fix: Stay in state 2'b10 when counter is not 3'b111
                end
            end
        endcase
        prev_data_in <= data_in; // Fix: Update prev_data_in with the current value of data_in
        prev_state <= state; // Fix: Update prev_state with the current value of state
    end
end

// Step 8: Reset data_out to 0 when not in the pulse detection state
// Fix: Correctly reset data_out to 0 when not in the pulse detection state
always @(posedge clk) begin
    if (state == 2'b00 && prev_state != 2'b10) begin
        data_out <= 0; // Fix: Reset data_out to 0 when in state 2'b00 and prev_state is not 2'b10
    end
    if (state == 2'b10 && counter == 3'b111) begin
        data_out <= 1; // Fix: Set data_out to 1 when in state 2'b10 and counter is 3'b111
    end
    if (rst_n == 0) begin
        data_out <= 0; // Fix: Reset data_out to 0 when reset signal is asserted
    end
end

endmodule