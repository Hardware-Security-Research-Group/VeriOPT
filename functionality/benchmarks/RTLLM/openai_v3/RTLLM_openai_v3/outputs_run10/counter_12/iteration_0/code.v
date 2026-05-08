module counter_12 (
    input wire rst_n,         // Reset signal (active low)
    input wire clk,           // Clock signal
    input wire valid_count,   // Signal to enable counting
    output reg [3:0] out      // 4-bit output representing the current count value
);

// Step 1: Declare the module `counter_12` with the specified input and output ports
// Step 2: Declare a 4-bit register `out` to hold the current count value

// Step 3: Create an always block sensitive to positive edge of `clk` and negative edge of `rst_n`
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement the reset condition
    // 4a: If `rst_n` is active low, reset the count value to 0
    if (!rst_n) begin
        out <= 4'b0000;
    end
    else if (valid_count) begin
        // Step 5: Implement counting logic when `valid_count` is active
        // 5a: Check if current count value `out` is 4'd11
        if (out == 4'd11) begin
            // 5b: If `out` is 4'd11, wrap around and reset to 0
            out <= 4'b0000;
        end
        else begin
            // 5c: Otherwise, increment the count value by 1
            out <= out + 1;
        end
    end
    // Step 6: If `valid_count` is 0, the counter remains paused (no changes needed here)
end

endmodule