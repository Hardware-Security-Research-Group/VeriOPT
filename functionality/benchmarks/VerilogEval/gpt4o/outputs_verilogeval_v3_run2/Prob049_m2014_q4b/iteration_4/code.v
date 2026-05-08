module TopModule (
    input  wire clk,  // Clock input
    input  wire ar,   // Asynchronous reset input (active low)
    input  wire d,    // Data input
    output reg  q     // Output of the D flip-flop
);

// Fix: Ensure the always block is sensitive to both the positive edge of clk and negative edge of ar
always @(posedge clk or negedge ar) begin
    // Fix: Correctly implement asynchronous reset logic with immediate priority
    if (!ar) begin
        // Asynchronous reset: If ar is low, immediately reset q to 0
        q <= 1'b0;
    end else begin
        // Correct D Flip-Flop Logic: Update q with the value of d on the rising edge of clk
        q <= d;
    end
end

// Output q is directly connected to the internal register q

endmodule