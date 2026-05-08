module JC_counter (
    input clk,          // Clock signal for synchronous operation
    input rst_n,        // Active-low reset signal to initialize the counter
    output reg [63:0] Q // 64-bit register representing the current count value
);

// Step 2, 3, 4: Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3: Reset Logic
        // If reset is active (low), set the counter to 0
        Q <= 64'b0;
    end else begin
        // Step 4: Johnson Counter Logic
        // Check the least significant bit (LSB) of the counter Q
        if (Q[0] == 0) begin
            // If LSB is 0, shift right and append 1 at the most significant bit (MSB)
            Q <= {1'b1, Q[63:1]};
        end else begin
            // If LSB is 1, shift right and append 0 at the MSB
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule