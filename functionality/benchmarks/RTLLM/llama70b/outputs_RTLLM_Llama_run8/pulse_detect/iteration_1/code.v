// Step 1: Declare the module pulse_detect with input and output ports
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
parameter s0 = 2'b00; // initial state
parameter s1 = 2'b01; // 0 to 1 transition
parameter s2 = 2'b10; // 1 to 0 transition
parameter s3 = 2'b11; // pulse detected

reg [1:0] state; // Declare a register to keep track of the current state
reg prev_data_in; // Declare a register to keep track of the previous input value

// Step 3: Implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0
    if (~rst_n) begin
        state <= s0; // Reset the state to the initial state
        data_out <= 0; // Reset the data_out output to 0
        prev_data_in <= 0; // Reset the previous input value to 0
    end else begin
        // For each state, check the value of data_in and transition to the next state accordingly
        prev_data_in <= data_in; // Update the previous input value
        case (state)
            s0: begin
                // If data_in is 0, stay in s0; if data_in is 1, transition to s1
                if (data_in == 0) begin
                    state <= s0;
                    data_out <= 0; // Fix: set data_out to 0 when state is s0
                end else begin
                    state <= s1;
                    data_out <= 0; // Fix: set data_out to 0 when state is s1
                end
            end
            s1: begin
                // If data_in is 1, stay in s1; if data_in is 0, transition to s2
                if (data_in == 1) begin
                    state <= s1;
                    data_out <= 0; // Fix: set data_out to 0 when state is s1
                end else begin
                    state <= s2;
                    data_out <= 1; // Fix: set data_out to 1 when state is s2
                end
            end
            s2: begin
                // If data_in is 0, stay in s2 and set data_out to 1; if data_in is 1, transition to s1 and set data_out to 0
                if (data_in == 0) begin
                    state <= s0; // Fix: transition to s0 when data_in is 0
                    data_out <= 1; // Fix: set data_out to 1 when state is s2
                end else begin
                    state <= s1;
                    data_out <= 0; // Fix: set data_out to 0 when state is s1
                end
            end
        endcase
    end
end

endmodule