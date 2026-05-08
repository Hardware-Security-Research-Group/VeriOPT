module TopModule (
    input clk,         // Clock input
    input areset,      // Asynchronous reset input
    input [7:0] d,     // 8-bit data input
    output reg [7:0] q // 8-bit data output
);

// Step 3: D Flip-Flop Logic
always @(posedge clk or posedge areset) begin
    // If areset is high, reset the output q to 0
    if (areset) begin
        q <= 8'b0;
    end else begin
        // On positive edge of clk, assign d to q
        q <= d;
    end
end

endmodule