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
reg [1:0] next_state; // Declare a register to keep track of the next state

// Step 3: Implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0
    if (~rst_n) begin
        state <= s0; // Reset the state to the initial state
        data_out <= 0; // Reset the data_out output to 0
    end else begin
        // For each state, check the value of data_in and transition to the next state accordingly
        case (state)
            s0: begin
                // If data_in is 0, stay in s0; if data_in is 1, transition to s1
                if (data_in == 0) begin
                    next_state <= s0;
                end else begin
                    next_state <= s1;
                end
            end
            s1: begin
                // If data_in is 1, stay in s1; if data_in is 0, transition to s2
                if (data_in == 1) begin
                    next_state <= s1;
                end else begin
                    next_state <= s2;
                end
            end
            s2: begin
                // If data_in is 0, stay in s2 and set data_out to 1; if data_in is 1, transition to s1 and set data_out to 0
                if (data_in == 0) begin
                    next_state <= s2;
                    data_out <= 1;
                end else begin
                    next_state <= s1;
                    data_out <= 0;
                end
            end
            s3: begin
                // If data_in is 0, transition to s0; if data_in is 1, stay in s3
                if (data_in == 0) begin
                    next_state <= s0;
                end else begin
                    next_state <= s3;
                end
            end
        endcase
        state <= next_state; // Update the state to the next state
    end
end

endmodule