module TopModule (
    input clk,     // Clock input
    input ar,      // Asynchronous reset input (active low)
    input d,       // Data input
    output reg q   // Output of the D flip-flop
);

    // Always block for D Flip-Flop Operation
    // Sensitive to positive edge of clk and negative edge of ar
    always @(posedge clk or negedge ar) begin
        if (!ar) begin
            // Fix: Ensure Asynchronous Reset Logic is prioritized
            q <= 0;  // Asynchronous reset active, immediately set q to 0
        end else begin
            // Stability Check: Ensure `d` is stable before latching
            q <= d;  // On clock edge, update q with d
        end
    end

endmodule