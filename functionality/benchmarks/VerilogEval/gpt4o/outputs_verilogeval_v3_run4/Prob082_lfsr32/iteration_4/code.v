module TopModule(
    input clk,            // Input clock signal
    input reset,          // Active high synchronous reset signal
    output reg [31:0] q   // 32-bit output representing the current LFSR state
);

    // Fix: Correct the feedback calculation for the Galois LFSR
    wire feedback = q[31] ^ q[21] ^ q[1] ^ q[0]; // Corrected XOR feedback logic

    // Step 2: Register Initialization
    initial begin
        q = 32'h1; // Initialize q to 32'h1
    end
    
    // Step 3: Synchronous Logic for LFSR
    always @(posedge clk) begin
        // Sub-step 3a: Handle synchronous reset
        if (reset) begin
            q <= 32'h1; // Reset the LFSR state to 32'h1
        end else begin
            // Sub-step 3b: Implement the LFSR shift logic
            q <= {q[30:0], feedback}; // Shift right and insert feedback at LSB
        end
    end

    // Step 4: Output Assignment
    // The output 'q' is directly assigned from the register q, no extra logic is needed here.

endmodule