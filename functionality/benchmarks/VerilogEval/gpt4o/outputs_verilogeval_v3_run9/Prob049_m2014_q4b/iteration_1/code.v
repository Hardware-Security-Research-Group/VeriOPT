module TopModule (
    input clk,   // Clock input
    input ar,    // Asynchronous reset input
    input d,     // Data input
    output reg q // Output q
);

// Step 2: Register Declaration
// Removed separate q_reg declaration to directly handle q in the always block

// Step 3: Always Block for D Flip-Flop Logic
always @(posedge clk or negedge ar) begin
    // Fix: Directly handle asynchronous reset within the always block
    if (!ar) begin
        q <= 1'b0; // Directly reset the output to 0 when ar is active low
    end else begin
        // On positive edge of clk, assign d to q
        q <= d;
    end
end

endmodule