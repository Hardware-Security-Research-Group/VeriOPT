module TopModule (
    input clk,            // Clock signal
    input areset,         // Asynchronous reset signal
    input [7:0] d,        // 8-bit input data
    output reg [7:0] q    // 8-bit output data
);

// Step 3: D Flip-Flops with Asynchronous Reset
always @(posedge clk or posedge areset) begin
    // Step 3a: If areset is high, set q to 0
    if (areset) begin
        q <= 8'b0;
    end
    // Step 3b: Otherwise, on positive edge of clk, assign d to q
    else begin
        q <= d;
    end
end

endmodule