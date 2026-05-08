// Define the module named 'TopModule'
module TopModule (
    input  clk,  // Clock input
    input  ar,   // Asynchronous reset input (active low)
    input  d,    // Data input
    output reg q // Output of D flip-flop
);

// Step 2: Implement the asynchronous reset logic
// The always block is sensitive to the positive edge of clk and negative edge of ar
always @(posedge clk or negedge ar) begin
    if (!ar) begin
        // If asynchronous reset is asserted, reset q to 0
        q <= 1'b0;
    end else begin
        // Step 3: Implement the D flip-flop logic
        // If reset is not asserted, store the input d into q on the positive edge of clk
        q <= d;
    end
end

endmodule