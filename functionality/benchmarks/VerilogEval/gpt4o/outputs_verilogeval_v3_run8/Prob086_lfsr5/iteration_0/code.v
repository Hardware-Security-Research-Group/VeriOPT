module TopModule (
    input clk,          // Clock signal
    input reset,        // Active-high synchronous reset
    output reg [4:0] q  // 5-bit output representing the LFSR state
);

    // Step 1: Module Declaration - Already done above

    // Step 2: Reset Logic
    always @(posedge clk) begin
        // 2a: Implement synchronous reset logic
        if (reset) begin
            // Set the LFSR output to 1 on reset
            q <= 5'b00001;
        end else begin
            // Step 3: LFSR Logic
            // 3a: Update LFSR state when reset is not active
            
            // 3b: Implement the Galois LFSR update logic
            // XOR the current LSB (q[0]) with the tapped bits (q[2] and q[4])
            // Shift all bits to the right by one position
            // Place the XOR result into the MSB (q[4])
            q <= {q[0] ^ q[2], q[4:1]};
        end
    end

    // Step 4: Output - Directly using q as the output, no additional logic needed
    // 4a: Assign the value of the register q to the output port q
    // (This is inherently achieved as q is declared as an output reg)

endmodule