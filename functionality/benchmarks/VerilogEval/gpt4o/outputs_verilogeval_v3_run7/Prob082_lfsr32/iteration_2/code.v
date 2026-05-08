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
        // Calculate the feedback bit using XOR operations on the specified tap positions.
        reg feedback; // Declare feedback as reg for proper usage in always block.
        feedback = q[0] ^ q[1] ^ q[21] ^ q[31]; // Tap positions: 32, 22, 2, and 1
        
        // Shift the register 'q' to the right by one position.
        // Update the most significant bit of 'q' with the calculated feedback bit.
        q <= {feedback, q[31:1]};
    end
end

endmodule