module TopModule(
    input clk,          // Clock input
    input areset,       // Asynchronous reset input (active high)
    input [7:0] d,      // 8-bit data input
    output reg [7:0] q  // 8-bit data output
);

// Step 3: Always Block for D Flip-Flops
// This block handles both the asynchronous reset and data latching on the positive clock edge
always @(posedge clk or posedge areset) begin
    // Step 3.1: Asynchronous Reset Logic
    if (areset) begin
        q <= 8'b0;  // Reset all bits to 0 when areset is high
    end else begin
        // Step 3.2: Data Latching
        q <= d;     // Latch the input data d to output q on the positive edge of clk
    end
end

endmodule