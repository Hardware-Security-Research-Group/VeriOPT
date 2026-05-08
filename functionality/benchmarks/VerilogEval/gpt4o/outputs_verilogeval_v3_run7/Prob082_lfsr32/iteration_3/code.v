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
        // Tap positions are 32, 22, 2, and 1.
        reg feedback; // Declare feedback as reg for proper usage in always block.
        feedback = q[0] ^ q[1] ^ q[21] ^ q[31]; // XOR tap positions to calculate feedback

        // Shift the register 'q' to the right by one position.
        q <= {feedback, q[31:1]}; // Update the most significant bit with feedback
    end
end

endmodule