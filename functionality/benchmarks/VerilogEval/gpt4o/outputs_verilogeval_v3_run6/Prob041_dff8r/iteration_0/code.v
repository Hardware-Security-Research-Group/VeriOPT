module TopModule (
    input clk,             // Step 1: Input port - Clock signal
    input reset,           // Step 1: Input port - Synchronous reset
    input [7:0] d,         // Step 1: Input port - 8-bit data input
    output reg [7:0] q     // Step 1: Output port - 8-bit data output
);

// Step 3: Synchronous Logic for D Flip-Flops
always @(posedge clk) begin
    if (reset) begin
        q <= 8'b0;        // Step 3a: If reset is high, set q to zero
    end else begin
        q <= d;           // Step 3b: Otherwise, assign input d to q
    end
end

endmodule