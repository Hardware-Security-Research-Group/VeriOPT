module lfsr_stream_cipher #(
    parameter N = 8,                      // Step 1: Parameter N for LFSR width
    parameter LFSR_POLY = 8'b10001110     // Step 1: Parameter for LFSR feedback polynomial
)(
    input clk,                            // Step 1: Clock signal
    input rst,                            // Step 1: Reset signal
    input [N-1:0] seed,                   // Step 1: Seed input for initialization
    input enable,                         // Step 1: Enable signal for LFSR operation
    output reg lfsr_out,                  // Step 1: Output bit from LFSR
    output reg [N-1:0] state              // Step 1: Current state of the LFSR
);

    // Step 2: Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Step 2a: Initialize state with seed on reset
            state <= seed; 
            // Step 2b: Reset output bit to 0
            lfsr_out <= 0;
        end else if (enable) begin
            // Step 3: Enable Logic and Feedback Logic
            // Step 4a: Compute feedback bit using LFSR_POLY
            // XOR feedback taps based on LFSR_POLY
            integer i;
            reg feedback;
            feedback = state[N-1]; // Start with MSB
            for (i = 0; i < N-1; i = i + 1) begin
                if (LFSR_POLY[i])
                    feedback = feedback ^ state[i];
            end

            // Step 4b: Shift state left, insert feedback at LSB
            state <= {state[N-2:0], feedback};
            
            // Step 5: Output Generation
            // Step 5a: Assign MSB of state to lfsr_out
            lfsr_out <= state[N-2];
        end
    end

endmodule