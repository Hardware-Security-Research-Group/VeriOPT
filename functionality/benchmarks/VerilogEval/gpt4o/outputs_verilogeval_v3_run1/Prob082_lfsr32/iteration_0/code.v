module TopModule (
    input clk,           // Clock signal
    input reset,         // Active high reset signal
    output reg [31:0] q  // 32-bit output register for LFSR state
);

// Step 1: Declare the Module and Ports
// - The module is named 'TopModule'.
// - Input ports: clk, reset
// - Output port: q as a 32-bit register

// Step 2: Initialize the LFSR on Reset
// - The LFSR is reset to 32'h1 when reset is high.

always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1;  // Reset the LFSR to the initial value
    end else begin
        // Step 3: Implement the Galois LFSR Logic
        // - Calculate the feedback bit by XORing the tap positions with the LSB of q.
        // - Update each bit of q according to the Galois LFSR logic.

        // Feedback is calculated using taps at positions 32, 22, 2, and 1
        wire feedback = q[0] ^ q[1] ^ q[21] ^ q[31];

        q <= {q[30:0], feedback};  // Shift right and insert feedback at MSB
    end
end

// Step 4: Output the LFSR State
// - The output q is continuously driven by the current state of the LFSR.

endmodule