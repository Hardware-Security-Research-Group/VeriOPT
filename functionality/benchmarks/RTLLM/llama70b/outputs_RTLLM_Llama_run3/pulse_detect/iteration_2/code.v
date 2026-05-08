// Step 1: Declare the module and its ports
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Define the states for pulse detection
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // State after detecting a 0
parameter s2 = 2'b10; // State after detecting a 1
parameter s3 = 2'b11; // State after detecting a 0 after a 1 (end of a pulse)

// Step 3: Implement the state transition logic
reg [1:0] state; // Register to keep track of the current state
reg [1:0] prev_state; // Register to keep track of the previous state
always @(posedge clk or negedge rst_n) begin
    // In the reset condition (~rst_n), set the state register to s0 and set data_out to 0
    if (~rst_n) begin
        state <= s0; // Reset state to initial state
        prev_state <= s0; // Reset previous state to initial state
        data_out <= 0; // Reset data_out to 0
    end else begin
        // For each state, check the value of data_in and transition to the next state accordingly
        case (state)
            s0: begin
                // If data_in is 0, stay in s0. If data_in is 1, transition to s1
                if (data_in == 0) begin
                    state <= s0; // Stay in s0
                end else begin
                    state <= s1; // Transition to s1
                end
            end
            s1: begin
                // If data_in is 1, transition to s2. If data_in is 0, transition to s0
                if (data_in == 1) begin
                    state <= s2; // Transition to s2
                end else begin
                    state <= s0; // Transition to s0
                end
            end
            s2: begin
                // If data_in is 0, transition to s3. If data_in is 1, stay in s2
                if (data_in == 0) begin
                    state <= s3; // Transition to s3
                end else begin
                    state <= s2; // Stay in s2
                end
            end
            s3: begin
                // If data_in is 0, set data_out to 1 and transition to s0. If data_in is 1, transition to s1
                if (data_in == 0) begin
                    // Fix: Set data_out to 1 when state is s3 and previous state is s2
                    if (prev_state == s2) begin
                        data_out <= 1; // Set data_out to 1
                    end else begin
                        data_out <= 0; // Set data_out to 0
                    end
                    state <= s0; // Transition to s0
                end else begin
                    state <= s1; // Transition to s1
                end
            end
        endcase
        prev_state <= state; // Update previous state
    end
end

// Fix: Set data_out to 0 when state is not s3 or previous state is not s2
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        data_out <= 0; // Reset data_out to 0
    end else if (state != s3 || prev_state != s2) begin
        data_out <= 0; // Set data_out to 0 when state is not s3 or previous state is not s2
    end
end

endmodule