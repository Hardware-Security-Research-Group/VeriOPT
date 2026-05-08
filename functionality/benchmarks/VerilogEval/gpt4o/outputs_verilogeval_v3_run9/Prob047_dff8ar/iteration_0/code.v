module TopModule (
    input clk,          // Clock signal
    input areset,       // Active high asynchronous reset signal
    input [7:0] d,      // 8-bit data input
    output reg [7:0] q  // 8-bit output representing the state of the flip-flops
);

// Step 2: Asynchronous Reset Logic
// Implement asynchronous reset logic to reset output to 0
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // If reset is active, set output q to 0
        q <= 8'b0;
    end else begin
        // Step 3: D Flip-Flop Logic
        // If reset is not active, update q with the input d
        q <= d;
    end
end

endmodule