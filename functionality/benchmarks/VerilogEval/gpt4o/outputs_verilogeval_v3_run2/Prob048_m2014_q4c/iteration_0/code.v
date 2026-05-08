module TopModule(
    input clk,   // Clock input
    input d,     // Data input
    input r,     // Synchronous reset input
    output reg q // Output of the D flip-flop
);

// Step 3: Always Block for D Flip-Flop Logic
always @(posedge clk) begin
    // Sub-step 3a: Synchronous Reset Logic
    if (r) begin
        q <= 1'b0; // Reset output to 0 when reset is active
    end
    // Sub-step 3b: D Flip-Flop Logic
    else begin
        q <= d; // Set output q to input d on the rising edge of clk when reset is not active
    end
end

endmodule