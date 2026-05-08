module counter_12 (
    input wire rst_n,          // Reset signal (active low)
    input wire clk,            // Clock signal
    input wire valid_count,    // Signal to enable counting
    output reg [3:0] out       // 4-bit output representing the current count value
);

// Implementation Steps:

// Step 1: Reset Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // If reset is active, set the counter to 0
        out <= 4'b0000;
    end else if (valid_count) begin
        // Step 2: Counting Logic
        if (out == 4'd11) begin
            // If the current count is 11, reset to 0
            out <= 4'b0000;
        end else begin
            // Otherwise, increment the counter
            out <= out + 1;
        end
    end
    // Step 3: Pause Logic
    // If valid_count is 0, the output register (out) remains unchanged
end

endmodule