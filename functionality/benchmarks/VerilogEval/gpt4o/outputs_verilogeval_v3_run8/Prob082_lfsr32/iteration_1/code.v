module TopModule (
    input clk,              // Input clock signal
    input reset,            // Input reset signal (active high)
    output reg [31:0] q     // 32-bit output register
);

// Define the polynomial for the taps (32, 22, 2, 1)
// This is already correctly set as the taps are in the correct positions
localparam [31:0] POLY = 32'h80000005;

// Step 2: Initialization and Reset
// On reset, set the LFSR to the initial state of 32'h1
always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1; // Reset state
    end else begin
        // Step 3, 4, 5: LFSR Logic
        // Shift the register right and calculate the feedback
        // The feedback is calculated using XOR on the tapped bits
        // Correcting feedback logic and ensuring it is correctly applied
        q <= {q[30:0], (q[31] ^ q[21] ^ q[1] ^ q[0])}; // Shift and feedback
    end
end

endmodule