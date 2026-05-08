module TopModule (
    input wire clk,            // Clock input
    input wire reset,          // Active high synchronous reset
    input wire [7:0] d,        // 8-bit input data
    output reg [7:0] q         // 8-bit output data
);

// Step 3: Always Block for D Flip-Flops
always @(negedge clk) begin
    // Substep 3a: Check for the synchronous reset condition
    if (reset) begin
        q <= 8'h34; // Reset q to 0x34
    end else begin
        // Substep 3b: Update q with the input d when reset is not active
        q <= d;
    end
end

endmodule