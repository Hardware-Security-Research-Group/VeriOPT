module TopModule (
    input clk,            // Clock input
    input reset,          // Synchronous reset input (active high)
    output reg [31:0] q   // 32-bit output for the LFSR state
);

always @(posedge clk) begin
    // Fix: Ensure proper initialization on reset
    if (reset) begin
        q <= 32'h1;  // Set the LFSR output to the initial value of 32'h1
    end else begin
        // Correct Feedback Logic Implementation
        // Tap positions are 32, 22, 2, and 1 (zero-based indices: 31, 21, 1, 0)
        reg feedback; // Fix: Declare feedback as reg for usage within always block
        feedback = q[31] ^ q[21] ^ q[1] ^ q[0]; // XOR tap positions to calculate feedback

        // Shift the register 'q' to the right by one position.
        q <= {q[30:0], feedback}; // Update the least significant bit with feedback
    end
end

endmodule