module pulse_detect (
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
reg [1:0] state; // 2-bit register to represent the states

// Step 3: Define the states of the pulse detection process
parameter s0 = 2'b00; // Initial state
parameter s1 = 2'b01; // State after detecting a 0-to-1 transition
parameter s2 = 2'b10; // State after detecting a 1-to-0 transition
parameter s3 = 2'b11; // State after detecting a pulse (i.e., a 0-to-1-to-0 transition)

// Step 4: Implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // Step 4: In the reset condition (~rst_n), set the state register to the initial state s0 and set the data_out output to 0, indicating no pulse
    if (~rst_n) begin
        state <= s0; // Set state to initial state
        data_out <= 1'b0; // Set data_out to 0
    end else begin
        // Step 5: Implement the state transitions
        case (state)
            s0: begin // s0
                // Step 5: s0 to s1: If data_in is 1, transition to s1
                if (data_in == 1'b1) begin
                    state <= s1; // Transition to s1
                end else begin
                    state <= s0; // Stay in s0
                end
            end
            s1: begin // s1
                // Step 5: s1 to s2: If data_in is 0, transition to s2
                if (data_in == 1'b0) begin
                    state <= s2; // Transition to s2
                end else begin
                    state <= s1; // Stay in s1
                end
            end
            s2: begin // s2
                // Step 5: s2 to s3: If data_in is 0, transition to s3
                if (data_in == 1'b0) begin
                    state <= s3; // Transition to s3
                    data_out <= 1'b1; // Set data_out to 1
                end else begin
                    state <= s2; // Stay in s2
                end
            end
            s3: begin // s3
                // Step 5: s3 to s0: If data_in is 0, transition to s0
                if (data_in == 1'b0) begin
                    state <= s0; // Transition to s0
                    data_out <= 1'b0; // Set data_out to 0
                end else begin
                    state <= s3; // Stay in s3
                end
            end
        endcase
    end
end

endmodule