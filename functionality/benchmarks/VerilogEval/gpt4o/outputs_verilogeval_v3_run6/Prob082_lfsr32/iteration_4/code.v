module TopModule (
    input clk,           // Clock input
    input reset,         // Reset input (active high)
    output reg [31:0] q  // 32-bit output representing the LFSR state
);

// Step 1: Module Declaration
// Already declared as 'TopModule' with inputs and outputs

always @(posedge clk) begin
    // Step 3: Synchronous Reset Logic
    if (reset) begin
        q <= 32'h1; // Initialize LFSR to 32'h1 when reset is active
    end else begin
        // Step 4: LFSR Logic
        // Fix: Declare feedback as a reg variable for procedural assignment
        reg feedback;  // Feedback calculation for LFSR
        
        // Fix: Calculate the feedback bit using XOR of specified taps
        // Correct tap positions: 32, 22, 2, and 1 correspond to q[31], q[21], q[1], and q[0]
        feedback = q[31] ^ q[21] ^ q[1] ^ q[0];
        
        // Fix: Shift the register and insert the feedback bit at the MSB
        q <= {feedback, q[31:1]};
    end
end

// Step 5: Output Assignment
// The output 'q' is directly the LFSR state

endmodule