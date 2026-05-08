// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    output reg [31:0] q
);

// Step 2: Define the initial state of the LFSR
// This will be handled in the reset logic

// Step 3: Implement the Galois LFSR logic
// Define the tap positions: 32, 22, 2, and 1
// Since Verilog uses 0-based indexing, we'll use 31, 21, 1, and 0
reg [31:0] next_q;

// Step 4: Implement the reset logic
// Reset the output q to 32'h1 when the reset signal is active high
always @(posedge clk) begin
    if (reset) begin
        // Step 2: Initialize q to 32'h1 on reset
        q <= 32'h1;
    end else begin
        // Step 5: Implement the sequential logic
        // Update the register on the positive edge of the clock, based on the next state calculated in Step 3
        q <= next_q;
    end
end

// Step 3: Implement the Galois LFSR logic
// Calculate the next state of the LFSR
always @(*) begin
    // Shift right the bits without a tap unchanged
    next_q = {q[30:0], 1'b0};
    
    // XOR the tap positions with the LSB output bit (q[0])
    next_q[31] = q[0] ^ q[21] ^ q[1] ^ q[0];
    next_q[21] = q[20] ^ q[0] ^ q[21] ^ q[0];
    next_q[1] = q[0] ^ q[0] ^ q[1] ^ q[0];
    next_q[0] = q[31] ^ q[21] ^ q[1] ^ q[0];
end

endmodule