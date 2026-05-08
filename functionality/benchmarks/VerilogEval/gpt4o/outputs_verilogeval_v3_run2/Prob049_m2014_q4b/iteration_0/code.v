module TopModule (
    input  wire clk,  // Clock input
    input  wire ar,   // Asynchronous reset input (active low)
    input  wire d,    // Data input
    output reg  q     // Output of the D flip-flop
);

// Step 2: Asynchronous Reset Logic
// The always block is sensitive to the positive edge of clk and negative edge of ar
always @(posedge clk or negedge ar) begin
    if (!ar) begin
        // Asynchronous reset: If ar is low, reset q to 0
        q <= 1'b0;
    end else begin
        // Step 3: D Flip-Flop Logic
        // If ar is not asserted, update q with the value of d on the rising edge of clk
        q <= d;
    end
end

// Step 4: Output Assignment
// Output q is already connected to the internal register q, no further action is needed

endmodule