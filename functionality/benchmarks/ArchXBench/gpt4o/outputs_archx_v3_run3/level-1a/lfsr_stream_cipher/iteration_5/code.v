module lfsr_stream_cipher #(
    parameter N = 8,                      // Parameter N for LFSR width
    parameter LFSR_POLY = 8'b10001110     // Parameter for LFSR feedback polynomial
)(
    input clk,                            // Clock signal
    input rst,                            // Reset signal
    input [N-1:0] seed,                   // Seed input for initialization
    input enable,                         // Enable signal for LFSR operation
    output reg lfsr_out,                  // Output bit from LFSR
    output reg [N-1:0] state              // Current state of the LFSR
);

    reg feedback; // Declare feedback reg outside the always block
    integer i; // Declare the loop variable outside the always block

    // Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Initialize state with seed on reset
            state <= seed; 
            // Fix: Reset output bit to a known state
            lfsr_out <= 0;
        end else if (enable) begin
            // Fix: Correct Feedback Calculation
            feedback = state[N-1]; // Start with MSB
            for (i = 0; i < N-1; i = i + 1) begin
                if (LFSR_POLY[i])
                    feedback = feedback ^ state[i];
            end

            // Fix: Assign Output Before Shifting State
            lfsr_out <= feedback; // Assign feedback to lfsr_out before state update
            
            // Fix: Correct Shift State and Insert Feedback
            state <= {feedback, state[N-1:1]};            
        end
    end

endmodule