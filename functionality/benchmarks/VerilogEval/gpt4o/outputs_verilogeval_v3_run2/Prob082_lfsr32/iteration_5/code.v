module TopModule(
    input clk,            // Clock signal
    input reset,          // Active high synchronous reset
    output reg [31:0] q   // 32-bit output
);

// Initial setup: Reset the LFSR output to 32'h1 on reset
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure the output q is reset to 32'h1 synchronously
        q <= 32'h1;
    end else begin
        // Fix: Correct the Galois LFSR Logic
        // Calculate the new input for LSB based on XOR of tap positions
        wire feedback = q[0] ^ q[1] ^ q[21] ^ q[31];
        // Shift the register and apply feedback to MSB
        q <= {q[30:0], feedback}; // Correct XOR and shift logic
    end
end

endmodule