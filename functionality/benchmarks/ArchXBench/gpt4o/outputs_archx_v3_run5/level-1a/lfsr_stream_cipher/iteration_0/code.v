module lfsr_stream_cipher #(
    parameter N = 8,                        // Step 2: Parameter for LFSR width
    parameter LFSR_POLY = 8'b10001110       // Step 2: Parameter for feedback polynomial
)(
    input clk,                              // Step 1: Clock input
    input rst,                              // Step 1: Reset input
    input [N-1:0] seed,                     // Step 1: Seed input for initialization
    input enable,                           // Step 1: Enable input for LFSR operation
    output reg lfsr_out,                    // Step 2: Output bit from LFSR
    output reg [N-1:0] state                // Step 2: State of the LFSR
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Reset Logic - Load seed value into state
        state <= seed;
    end else if (enable) begin
        // Step 4: LFSR Shift and Feedback Logic
        // Calculate feedback bit using XOR with polynomial
        // Feedback bit is the XOR of selected bits based on LFSR_POLY
        integer i;
        reg feedback_bit;
        feedback_bit = state[N-1];  // Start with the MSB
        for (i = N-2; i >= 0; i = i - 1) begin
            if (LFSR_POLY[i]) begin
                feedback_bit = feedback_bit ^ state[i];
            end
        end
        // Shift state and insert feedback_bit at LSB
        state <= {state[N-2:0], feedback_bit};
    end
end

always @(*) begin
    // Step 5: Output Logic - Assign MSB of state to lfsr_out
    lfsr_out = state[N-1];
end

endmodule