module lfsr_stream_cipher #(
    parameter N = 8,                                 // Step 1: Parameter for LFSR width
    parameter LFSR_POLY = 8'b10001110                // Step 1: Parameter for feedback polynomial
)(
    input clk,                                       // Step 1: Clock signal
    input rst,                                       // Step 1: Reset signal
    input [N-1:0] seed,                              // Step 1: Seed value for initialization
    input enable,                                    // Step 1: Enable signal for LFSR operation
    output reg lfsr_out,                             // Step 1: Output bit of the LFSR
    output reg [N-1:0] state                         // Step 1: Current state of the LFSR
);

    wire feedback_bit;                               // Step 3: Wire for the feedback bit

    // Step 2: Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= seed;                           // Step 2: Initialize state with seed on reset
        end
    end

    // Step 3: Feedback Bit Calculation
    assign feedback_bit = ^(state & LFSR_POLY);      // Step 3: Calculate feedback bit using XOR

    // Step 4: LFSR Update Logic
    always @(posedge clk) begin
        if (enable) begin
            state <= {state[N-2:0], feedback_bit};   // Step 4: Shift state and insert feedback bit
        end
    end

    // Step 5: Assign Output
    always @(*) begin
        lfsr_out = state[N-1];                       // Step 5: Output the MSB of the state
    end

endmodule