// Step 1: Declare the module pulse_detect with input and output ports as specified in the ports statement.
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Define the state machine
parameter s0 = 2'b00; // initial state
parameter s1 = 2'b01; // data_in = 0
parameter s2 = 2'b10; // data_in = 1
parameter s3 = 2'b11; // data_in = 0 after data_in = 1

// Step 3: Declare a register state to keep track of the current state of the pulse detection process.
reg [1:0] state;
reg [1:0] next_state;
reg prev_data_in; // Fix: Added a register to store the previous value of data_in
reg prev_state; // Fix: Added a register to store the previous state

// Step 4: Implement the state machine logic
// Inside an always block, sensitive to the positive edge of the clk signal and the negative edge of the rst_n signal,
// implement the logic for pulse detection and output generation.
always @(posedge clk or negedge rst_n) begin
    // Step 5: Reset condition
    if (~rst_n) begin
        // In the reset condition, set the state register to the initial state and set the data_out output to 0.
        state <= s0;
        data_out <= 0;
        prev_data_in <= 0; // Fix: Initialize prev_data_in to 0 in reset condition
        prev_state <= s0; // Fix: Initialize prev_state to s0 in reset condition
    end
    else begin
        // For each state, check the value of data_in and transition to the next state accordingly.
        state <= next_state;
        prev_data_in <= data_in; // Fix: Update prev_data_in with the current value of data_in
        prev_state <= state; // Fix: Update prev_state with the current state
    end
end

// Step 6: Implement the next state logic
always @(*) begin
    // Use a case statement to handle the different states.
    case (state)
        // Step 7: Handle the initial state
        s0: begin
            if (data_in == 0) begin
                // Transition to state s1 if data_in is 0.
                next_state <= s1;
            end
            else begin
                // Transition to state s2 if data_in is 1.
                next_state <= s2;
            end
        end

        // Step 8: Handle state s1
        s1: begin
            if (data_in == 1) begin
                // Transition to state s2 if data_in is 1.
                next_state <= s2;
            end
            else begin
                // Stay in state s1 if data_in is 0.
                next_state <= s1;
            end
        end

        // Step 9: Handle state s2
        s2: begin
            if (data_in == 0) begin
                // Transition to state s3 if data_in is 0.
                next_state <= s3;
            end
            else begin
                // Stay in state s2 if data_in is 1.
                next_state <= s2;
            end
        end

        // Step 10: Handle state s3
        s3: begin
            if (data_in == 0) begin
                // Transition to state s1 if data_in is 0.
                next_state <= s1;
            end
            else begin
                // Transition to state s2 if data_in is 1.
                next_state <= s2;
            end
        end
    endcase
end

// Step 11: Update data_out based on the current state
always @(posedge clk) begin
    // Fix: Check if the previous state was s2 and the current state is s3, and data_in is 0
    if (prev_state == s2 && state == s3 && data_in == 0) begin
        // Set data_out to 1 if the previous state was s2 and the current state is s3, and data_in is 0
        data_out <= 1;
    end
    else begin
        // Set data_out to 0 otherwise
        data_out <= 0;
    end
end

endmodule