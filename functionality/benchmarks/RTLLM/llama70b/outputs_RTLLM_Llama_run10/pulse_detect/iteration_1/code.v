module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 1: Declare the module and its ports
// The module name is pulse_detect with input ports clk, rst_n, data_in, and output port data_out

// Step 2: Declare the state register
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // Data_in = 0
parameter s2 = 2'b10; // Data_in = 1
parameter s3 = 2'b11; // Pulse detected

reg [1:0] state; // Current state
reg [1:0] next_state; // Next state

// Step 3: Implement the pulse detection logic
// Inside an always block, sensitive to the positive edge of clk and the negative edge of rst_n
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the reset condition
    if (~rst_n) begin
        // Set the state register to the initial state and set data_out to 0
        state <= s0;
        data_out <= 0;
    end else begin
        // Step 5: Implement the pulse detection states
        case (state)
            s0: begin
                // If data_in = 0, stay in s0 (Fix: changed from s1 to s0)
                // This is because we want to stay in the initial state until data_in becomes 1
                if (data_in == 0) begin
                    next_state <= s0; // Fix: stay in s0 when data_in = 0
                end else begin
                    // If data_in = 1, transition to s1
                    next_state <= s1;
                end
            end
            s1: begin
                // If data_in = 1, transition to s2
                if (data_in == 1) begin
                    next_state <= s2;
                end else begin
                    // If data_in = 0, transition back to s0 (Fix: changed from s2 to s0)
                    // This is because we want to reset the state machine if data_in becomes 0
                    next_state <= s0; // Fix: transition to s0 when data_in = 0
                end
            end
            s2: begin
                // If data_in = 0, transition to s3 (pulse detected)
                if (data_in == 0) begin
                    next_state <= s3;
                end else begin
                    // If data_in = 1, stay in s2 (Fix: changed from s1 to s2)
                    // This is because we want to stay in this state until data_in becomes 0
                    next_state <= s2; // Fix: stay in s2 when data_in = 1
                end
            end
            s3: begin
                // If data_in = 1, transition back to s1
                if (data_in == 1) begin
                    next_state <= s1; // Fix: transition to s1 when data_in = 1
                end else begin
                    // If data_in = 0, transition back to s0
                    next_state <= s0; // Fix: transition to s0 when data_in = 0
                end
            end
        endcase
        // Update the state register
        state <= next_state;
        // Step 6: Assign the output signal
        if (state == s3) begin
            // If the current state is s3 (pulse detected), set data_out to 1
            data_out <= 1;
        end else begin
            // Otherwise, set data_out to 0
            data_out <= 0;
        end
    end
end

endmodule