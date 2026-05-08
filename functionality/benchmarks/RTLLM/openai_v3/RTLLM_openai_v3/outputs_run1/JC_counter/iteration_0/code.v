module JC_counter (
    input clk,           // Clock signal
    input rst_n,         // Active-low reset signal
    output reg [63:0] Q  // 64-bit register representing the current count value
);

// Implementation Step 3: Always block sensitive to clk and rst_n
always @(posedge clk or negedge rst_n) begin
    // Implementation Step 4: Reset logic
    if (!rst_n) begin
        Q <= 64'b0; // Reset the counter to 0
    end else begin
        // Implementation Step 5: Counter logic
        if (Q[0] == 1'b0) begin
            // Shift right and set MSB to 1 when LSB is 0
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Shift right and set MSB to 0 when LSB is 1
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule