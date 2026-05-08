module TopModule (
    input clk,          // Clock input
    input areset,       // Asynchronous reset input (active high)
    input [7:0] d,      // 8-bit data input
    output reg [7:0] q  // 8-bit output
);

    // Step 3: Always block for asynchronous reset and D flip-flop operation
    always @(posedge clk or posedge areset) begin
        // Fix: Ensure asynchronous reset is checked correctly
        if (areset) begin
            // If areset is high, reset q to 0
            q <= 8'b0;
        end else begin
            // Otherwise, capture the input d on the positive edge of clk
            q <= d;
        end
    end

endmodule