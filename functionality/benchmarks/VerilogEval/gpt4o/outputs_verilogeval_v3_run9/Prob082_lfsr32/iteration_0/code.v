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
        q <= 32'h1; // Reset the LFSR to the initial state 32'h1
    end else begin
        // Substep 3b: Implement LFSR shifting logic
        q <= {q[0] ^ q[31],         // New bit 31
              q[31:23],             // Unchanged bits 30 to 23
              q[0] ^ q[22],         // New bit 22
              q[22:3],              // Unchanged bits 21 to 3
              q[0] ^ q[2],          // New bit 2
              q[2:1],               // Unchanged bit 1
              q[0] ^ q[1]};         // New bit 0, XOR with itself, remains unchanged
    end
end

// Step 4: Output Assignment
// The output assignment is directly to 'q' as the output port is declared as reg

endmodule