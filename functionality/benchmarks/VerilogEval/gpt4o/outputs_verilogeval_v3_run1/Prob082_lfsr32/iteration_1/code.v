module TopModule (
    input clk,           // Clock signal
    input reset,         // Active high reset signal
    output reg [31:0] q  // 32-bit output register for LFSR state
);

// Step 1: Declare the Module and Ports
// - The module is named 'TopModule'.
// - Input ports: clk, reset
// - Output port: q as a 32-bit register

// Fix: Declare the feedback wire outside of the procedural block
wire feedback;

// Fix: Use continuous assignment for feedback calculation
// Continuous assignment for feedback calculation using taps at positions 32, 22, 2, and 1
assign feedback = q[0] ^ q[1] ^ q[21] ^ q[31];

always @(posedge clk) begin
    if (reset) begin
        q <= 32'h1;  // Reset the LFSR to the initial value
    end else begin
        // Step 3: Implement the Galois LFSR Logic
        // Shift right and insert feedback at MSB
        q <= {q[30:0], feedback};
    end
end

// Step 4: Output the LFSR State
// - The output q is continuously driven by the current state of the LFSR.

endmodule