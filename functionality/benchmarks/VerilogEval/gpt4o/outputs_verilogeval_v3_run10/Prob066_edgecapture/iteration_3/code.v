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
            integer i;
            // Fix: Iterate over each bit to detect transitions
            for (i = 0; i < 32; i = i + 1) begin
                // Fix: If previous input is 1 and current input is 0, set the output bit to 1
                if (previous_input[i] && !in[i]) begin
                    out[i] <= 1'b1;
                end
                // Ensure the output bit remains set once detected
                else begin
                    out[i] <= out[i];
                end
            end
            // Fix: Update previous_input with the current input
            previous_input <= in;
        end
    end

endmodule