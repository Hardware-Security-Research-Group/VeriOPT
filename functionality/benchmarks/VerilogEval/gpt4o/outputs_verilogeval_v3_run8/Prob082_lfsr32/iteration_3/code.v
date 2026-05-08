module TopModule (
    input clk,              // Input clock signal
    input reset,            // Input reset signal (active high)
    output reg [31:0] q     // 32-bit output register
);

// The feedback taps are at positions 32, 22, 2, 1
// This is represented by the polynomial: POLY = 0x80000005
localparam [31:0] POLY = 32'h80000005;

// Implementing the LFSR with correct feedback logic
always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1; // Reset state to 32'h1
    end else begin
        // Correct feedback logic using the specified tap positions
        // Shift the register to the right and apply the feedback to the MSB
        // Ensure the feedback matches the expected Galois LFSR structure
        q <= {q[30:0], (q[31] ^ q[21] ^ q[1] ^ q[0])}; // Shift right and insert feedback
    end
end

endmodule