module TopModule (
    input clk,   // Clock input
    input ar,    // Asynchronous reset input
    input d,     // Data input
    output reg q // Output q
);

// Always Block for D Flip-Flop Logic
always @(posedge clk or negedge ar) begin
    // Fix: Ensuring asynchronous reset is robustly handled
    if (!ar) begin
        q <= 1'b0; // Reset the output to 0 when ar is active low
    end else begin
        // On positive edge of clk, capture data
        q <= d;
    end
end

endmodule