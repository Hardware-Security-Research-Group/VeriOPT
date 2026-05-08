module TopModule (
    input clk,  // Clock input
    input d,    // Data input
    input r,    // Synchronous reset input
    output reg q // Output of the flip-flop
);

// Implementation of D flip-flop with synchronous reset
always @(posedge clk) begin
    // Step 4: Synchronous Reset Logic
    if (r) begin
        // If reset is high, set q to 0
        q <= 1'b0;
    end else begin
        // Otherwise, store the value of d into q
        q <= d;
    end
end

endmodule