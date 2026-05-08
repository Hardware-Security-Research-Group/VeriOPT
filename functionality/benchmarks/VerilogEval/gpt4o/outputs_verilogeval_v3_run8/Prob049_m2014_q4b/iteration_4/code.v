module TopModule (
    input  clk,   // Clock signal
    input  ar,    // Asynchronous reset (active low)
    input  d,     // Data input
    output reg q  // Data output
);

// Always block for D Flip-Flop Logic with Asynchronous Reset
always @(posedge clk or negedge ar) begin
    // Fix: Ensure the asynchronous reset 'ar' is active (low)
    if (!ar) begin
        q <= 1'b0; // Fix: Reset q to 0 immediately when ar is low
    end else begin
        // On positive edge of clk, assign input 'd' to 'q'
        q <= d; // Ensure correct D flip-flop behavior
    end
end

endmodule