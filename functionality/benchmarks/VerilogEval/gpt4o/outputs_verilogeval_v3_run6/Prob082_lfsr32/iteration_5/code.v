module TopModule (
    input clk,           // Clock input
    input reset,         // Reset input (active high)
    output reg [31:0] q  // 32-bit output representing the LFSR state
);

always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1; // Initialize LFSR to 32'h1 when reset is active
    end else begin
        // Step 4: LFSR Logic
        // Fix: Correct feedback calculation using specified tap positions
        // Tap positions: 32, 22, 2, and 1 correspond to q[31], q[21], q[1], and q[0]
        reg feedback = q[31] ^ q[21] ^ q[1] ^ q[0];
        
        // Fix: Shift the register and insert the feedback bit at the MSB
        q <= {feedback, q[31:1]};
    end
end

endmodule