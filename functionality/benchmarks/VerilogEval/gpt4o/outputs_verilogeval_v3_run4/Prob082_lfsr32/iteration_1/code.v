module TopModule(
    input clk,            // Input clock signal
    input reset,          // Active high synchronous reset signal
    output reg [31:0] q   // 32-bit output representing the current LFSR state
);

    // Fix: Declare feedback outside the always block
    reg feedback; // Feedback bit for LFSR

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
            // Calculate feedback as XOR of the tapped positions with LSB (q[0])
            feedback = q[0] ^ q[1] ^ q[21] ^ q[31]; // Fix: Compute feedback inside always block
            q <= {feedback, q[31:1]}; // Shift right and insert feedback at MSB
        end
    end

    // Step 4: Output Assignment
    // The output 'q' is directly assigned from the register q, no extra logic is needed here.

endmodule