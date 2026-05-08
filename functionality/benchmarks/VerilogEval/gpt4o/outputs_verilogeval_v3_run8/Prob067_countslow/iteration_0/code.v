module TopModule (
    input clk,          // Clock signal
    input reset,        // Active high synchronous reset
    input slowena,      // Enable signal to increment the counter
    output reg [3:0] q  // 4-bit output for the counter value
);

// Step 2: Counter Logic
always @(posedge clk) begin
    // Substep 2a: Check for reset signal
    if (reset) begin
        q <= 4'b0000;  // Reset the counter to 0
    end
    // Substep 2b: Check for slowena signal
    else if (slowena) begin
        // Substep 2c: Check if counter is at 9
        if (q == 4'b1001) begin
            q <= 4'b0000;  // Wrap counter around to 0
        end
        // Substep 2d: Increment the counter
        else begin
            q <= q + 1;  // Increment the counter
        end
    end
end

endmodule