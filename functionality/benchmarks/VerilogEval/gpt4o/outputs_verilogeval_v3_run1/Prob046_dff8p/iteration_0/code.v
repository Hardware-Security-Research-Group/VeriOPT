module TopModule (
    input wire clk,          // Clock input
    input wire reset,        // Active high synchronous reset
    input wire [7:0] d,      // 8-bit data input
    output reg [7:0] q       // 8-bit data output
);

// Step 2: Implement D Flip-Flop Logic
// Step 2a: Use an always block triggered on the negative edge of clk
always @(negedge clk) begin
    // Step 3: Implement Synchronous Reset Logic
    // Step 3a: Check if reset is active
    if (reset) begin
        // Step 3b: If reset is active, set q to 0x34 (8'b00110100)
        q <= 8'b00110100;
    end else begin
        // Step 3c: If reset is not active, assign input d to output q
        q <= d;
    end
end

// Note: Step 4 (Output Assignment) is inherently handled by the output reg declaration

endmodule