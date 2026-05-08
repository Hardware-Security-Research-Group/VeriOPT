module lfsr_stream_cipher #(
    parameter N = 8,                        // Parameter for LFSR width
    parameter LFSR_POLY = 8'b10001110       // Parameter for feedback polynomial
)(
    input clk,                              // Clock input
    input rst,                              // Reset input
    input [N-1:0] seed,                     // Seed input for initialization
    input enable,                           // Enable input for LFSR operation
    output reg lfsr_out,                    // Output bit from LFSR
    output reg [N-1:0] state                // State of the LFSR
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Fix: Reset Logic - Load seed value into state
        state <= seed;
    end else if (enable) begin
        // Fix: LFSR Shift and Feedback Logic
        integer i;
        reg feedback_bit;
        feedback_bit = state[N-1];  // Start with the MSB as per feedback calculation
        for (i = N-2; i >= 0; i = i - 1) begin
            if (LFSR_POLY[i]) begin
                feedback_bit = feedback_bit ^ state[i];
            end
        end
        // Fix: Shift state and insert feedback_bit at MSB
        state <= {feedback_bit, state[N-1:1]};
    end
end

always @(*) begin
    // Fix: Output Logic - Assign LSB of state to lfsr_out
    lfsr_out = state[0];
end

endmodule