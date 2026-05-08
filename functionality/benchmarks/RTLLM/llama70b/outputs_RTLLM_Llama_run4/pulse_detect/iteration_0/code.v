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

// Step 3: Declare a register p_data_in to store the previous value of data_in
reg p_data_in;

// Step 4: Inside an always block, sensitive to the positive edge of the clk signal and the negative edge of the rst_n signal, implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // Step 4a: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0, indicating no pulse
    if (~rst_n) begin
        state <= s0;
        data_out <= 0;
    end else begin
        // Step 4b: For each state, check the value of data_in and transition to the next state accordingly
        case (state)
            s0: begin
                // Step 5: Define the states of the pulse detection process
                // If data_in is 1 and the current state is 0, transition to state 1
                if (data_in == 1) begin
                    state <= s1;
                end else begin
                    // If data_in is 0 and the current state is 0, stay in state 0
                    state <= s0;
                end
            end
            s1: begin
                // If data_in is 0 and the current state is 1, transition to state 2
                if (data_in == 0) begin
                    state <= s2;
                end else begin
                    // If data_in is 1 and the current state is 1, stay in state 1
                    state <= s1;
                end
            end
            s2: begin
                // Step 6: Implement the state transition logic
                // If data_in is 0 and the current state is 2, set data_out to 1 and transition to state 0
                if (data_in == 0) begin
                    data_out <= 1;
                    state <= s0;
                end else begin
                    // If data_in is 1 and the current state is 2, transition to state 1
                    state <= s1;
                end
            end
        endcase
    end
end

// Step 7: Implement the output generation logic
// This is already handled in the previous always block

// Step 8: Store the previous value of data_in
always @(posedge clk) begin
    p_data_in <= data_in;
end

endmodule