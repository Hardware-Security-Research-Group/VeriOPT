module TopModule (
    input wire clk,       // Clock input
    input wire reset,     // Active high synchronous reset
    input wire [7:0] d,   // 8-bit data input
    output reg [7:0] q    // 8-bit data output
);

// Step 3: Always Block for D Flip-Flops
always @(posedge clk) begin
    // Sub-step 3a: Check for reset condition
    if (reset) begin
        q <= 8'b0;  // Set output to zero if reset is high
    end else begin
        // Sub-step 3b: Assign input d to output q on clock edge
        q <= d;
    end
end

endmodule