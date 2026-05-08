module counter_12 (
    input wire rst_n,        // Reset signal (active low)
    input wire clk,          // Clock signal
    input wire valid_count,  // Signal to enable counting
    output reg [3:0] out     // 4-bit output representing the current count value
);

    // Step 1: Always block to implement the counter logic
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Reset Logic
        if (!rst_n) begin
            // If reset is active, set the count to 0
            out <= 4'b0000;
        end else begin
            // Step 3: Counting Logic
            if (valid_count) begin
                // If valid_count is 1, increment the counter
                if (out == 4'd11) begin
                    // If the counter reaches the maximum value (11), wrap around to 0
                    out <= 4'b0000;
                end else begin
                    // Otherwise, increment the counter
                    out <= out + 1;
                end
            end
            // Step 4: Pause Logic
            // If valid_count is 0, do nothing and keep the current count value
        end
    end
endmodule