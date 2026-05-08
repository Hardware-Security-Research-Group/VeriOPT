// Step 1: Declare the module pulse_detect with input and output ports as specified in the ports statement
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
parameter s0 = 2'b00; // initial state
parameter s1 = 2'b01; // data_in is 1
parameter s2 = 2'b10; // data_in is 0, waiting for pulse confirmation
reg [1:0] state;
reg [2:0] counter; // counter to track the number of clock cycles since the last pulse

// Step 3: Implement the state machine to detect pulse
// Fix: Use a separate counter to track the number of clock cycles since the last pulse
always @(posedge clk or negedge rst_n) begin
    // Step 4: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0, indicating no pulse
    if (~rst_n) begin
        state <= s0;
        counter <= 3'b000;
        data_out <= 0; // Fix: Reset data_out to 0 in the reset condition
    end else begin
        case (state)
            s0: begin
                // Step 5: If data_in is 1, transition to state s1
                if (data_in == 1) begin
                    state <= s1;
                    counter <= 3'b001;
                end else begin
                    state <= s0;
                end
            end
            s1: begin
                // Step 6: If data_in is 0, transition to state s2
                if (data_in == 0) begin
                    state <= s2;
                end else begin
                    state <= s1;
                end
            end
            s2: begin
                // Step 7: If data_in is 1, transition back to state s1
                if (data_in == 1) begin
                    state <= s1;
                end else if (counter == 3'b111) begin
                    // Step 8: If the counter reaches 3'b111, set data_out to 1 and transition to state s0
                    state <= s0;
                    data_out <= 1; // Fix: Set data_out to 1 when a pulse is detected
                end else begin
                    // Step 9: Increment the counter and stay in state s2
                    counter <= counter + 1'b1;
                    state <= s2;
                end
            end
        endcase
    end
end

// Step 10: Reset data_out to 0 when not in the pulse detection state
always @(posedge clk) begin
    // Fix: Reset data_out to 0 when not in the pulse detection state
    if (state == s0 && counter == 3'b000) begin
        data_out <= 0;
    end
end

endmodule