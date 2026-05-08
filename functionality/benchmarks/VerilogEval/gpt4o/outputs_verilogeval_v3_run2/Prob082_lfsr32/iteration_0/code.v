module TopModule(
    input clk,            // Clock signal
    input reset,          // Active high synchronous reset
    output reg [31:0] q   // 32-bit output
);

// Parameter representing the polynomial taps for the Galois LFSR 
// Taps: 32, 22, 2, 1 (represented as a polynomial mask)
parameter [31:0] TAPS = 32'h10000004;

// Initial setup: Reset the LFSR output to 32'h1 on reset
always @(posedge clk) begin
    if (reset) begin
        // Step 2: Reset the output q to 32'h1 synchronously
        q <= 32'h1;
    end else begin
        // Step 3: Galois LFSR Logic
        // Shift the register right and apply XOR for tap positions
        q[31] <= q[0]; // The MSB is updated by q[0] XORed with the taps
        q[30:1] <= q[31:2]; // Shift bits 31 down to 1
        q[0] <= q[31] ^ q[21] ^ q[1] ^ q[0]; // XOR taps with q[0]
    end
end

// The output is directly driven by the register q
// Step 5: Assign the computed value to the output q
// This is already inherently done by the definition of q as an output reg

endmodule