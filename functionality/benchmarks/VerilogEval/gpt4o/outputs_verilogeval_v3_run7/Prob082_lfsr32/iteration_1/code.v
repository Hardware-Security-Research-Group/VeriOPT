module TopModule (
    input clk,            // Clock input
    input reset,          // Synchronous reset input (active high)
    output reg [31:0] q   // 32-bit output for the LFSR state
);

// Implementation Step 1: Register Declaration
// Declare a 32-bit register 'q' to hold the current state of the LFSR.
// The output 'q' is already declared as a reg with 32 bits.

always @(posedge clk) begin
    // Implementation Step 2: Reset Logic
    if (reset) begin
        // If reset is high, set the LFSR output 'q' to the initial value of 32'h1.
        q <= 32'h1;
    end else begin
        // Implementation Step 3: LFSR Logic
        // Declare feedback as reg inside the procedural block.
        reg feedback; // Fix: Declare feedback as reg for proper usage in always block.
        
        // Calculate the feedback bit using XOR operations on the specified tap positions.
        // Tap positions: 32, 22, 2, and 1.
        // The feedback bit is calculated by XORing the output bit positions.
        feedback = q[0] ^ q[1] ^ q[21] ^ q[31];
        
        // Shift the register 'q' to the right by one position.
        // Update the most significant bit of 'q' with the calculated feedback bit.
        q <= {feedback, q[31:1]};
    end
end

// Implementation Step 4: Output Assignment
// The output 'q' is already assigned as it is continuously updated in the always block.

endmodule