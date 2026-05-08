// Define the module named 'TopModule'
module TopModule (
    input  clk,  // Clock input
    input  ar,   // Asynchronous reset input (active low)
    input  d,    // Data input
    output reg q // Output of D flip-flop
);

// Fixes implemented: Double-check asynchronous reset logic and proper initialization

// The always block is sensitive to the positive edge of clk and negative edge of ar
always @(posedge clk or negedge ar) begin
    if (!ar) begin
        // Asynchronous reset: Set q to 0 when ar is active low
        q <= 1'b0;
    end else begin
        // D Flip-Flop Logic: Capture the input d into q on the positive edge of clk
        q <= d;
    end
end

initial begin
    // Proper initialization of q
    q = 1'b0;
end

endmodule