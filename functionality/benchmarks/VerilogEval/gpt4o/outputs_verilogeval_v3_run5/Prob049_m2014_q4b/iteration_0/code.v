module TopModule (
    input clk,   // Clock input
    input ar,    // Asynchronous reset (active low)
    input d,     // Data input
    output reg q // Output of the flip-flop
);

// Step 3: Asynchronous Reset Logic and Positive Edge Triggered Logic
always @(posedge clk or negedge ar) begin
    // Step 4: Check for asynchronous reset condition
    if (!ar) begin
        q <= 1'b0; // Reset the output to 0 if reset is active
    end else begin
        // Step 5: Capture input 'd' on positive edge of 'clk' if reset is not active
        q <= d;
    end
end

endmodule