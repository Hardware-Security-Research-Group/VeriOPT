module TopModule (
    input clk,                // Clock input
    input reset,              // Active high synchronous reset
    input [31:0] in,          // 32-bit input vector
    output reg [31:0] out     // 32-bit output vector
);

    // Register to store the previous input value
    reg [31:0] previous_input;

    // Always block for sequential logic
    always @(posedge clk) begin
        // Fix: Check for reset condition
        if (reset) begin
            // Fix: Reset logic - set output and previous input to 0
            out <= 32'b0;
            previous_input <= 32'b0;
        end else begin
            // Fix: Detect transitions from 1 to 0 using bitwise operations
            out <= out | (previous_input & ~in);
            // Fix: Update previous_input with the current input
            previous_input <= in;
        end
    end

endmodule