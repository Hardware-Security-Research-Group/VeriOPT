module counter_12 (
    input wire rst_n,         // Input: Reset signal (active low)
    input wire clk,           // Input: Clock signal
    input wire valid_count,   // Input: Signal to enable counting
    output reg [3:0] out      // Output: 4-bit output representing the current count value
);

// Step 3: Always block for counting logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Logic
    if (!rst_n) begin
        // If reset is active, set the count to 0
        out <= 4'b0000;
    end else begin
        // Step 5: Counting Logic
        if (valid_count) begin
            if (out == 4'd11) begin
                // If count reaches 11, wrap around to 0
                out <= 4'b0000;
            end else begin
                // Otherwise, increment the count
                out <= out + 1;
            end
        end
        // If valid_count is 0, do nothing (hold the current count value)
    end
end

endmodule