module TopModule(
    input clk,           // Clock signal
    input reset,         // Synchronous reset signal (active high)
    output reg [31:0] q  // 32-bit output for the LFSR state
);

// Step 1: Module Declaration
// Inputs and outputs declared as per the requirement

// Step 2: Register Initialization
// Declare a 32-bit register to hold the LFSR state
// reg [31:0] q; // Already included in the output port declaration

// Step 3: Synchronous Process for LFSR
always @(posedge clk) begin
    // Substep 3a: Implement synchronous reset functionality
    if (reset) begin
        q <= 32'h1; // Fix: Reset the LFSR to the initial state 32'h1
    end else begin
        // Substep 3b: Implement LFSR shifting logic with correct taps
        // Apply the specified taps at positions 32, 22, 2, and 1
        q <= {q[0] ^ q[31] ^ q[21] ^ q[1], // Fix: Correct XOR logic for taps at positions 32, 22, 2, and 1
              q[31:1]};                    // Fix: Shift all bits to the right, filling in new bit 31
    end
end

// Step 4: Output Assignment
// The output assignment is directly to 'q' as the output port is declared as reg

endmodule