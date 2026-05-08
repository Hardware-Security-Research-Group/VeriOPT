// Step 1: Define the module interface
module TopModule(
    input clk, // 1-bit clock signal
    input reset, // 1-bit reset signal, active high
    output reg [31:0] q // 32-bit output signal
);

// Step 2: Initialize the output signal q
reg [31:0] q; // 32-bit register to store the output signal

// Step 3: Implement the Galois LFSR logic
// Define the tap positions for the Galois LFSR: 32, 22, 2, and 1
// Use XOR gates to produce the next state of the shift register
// Shift the bits right unchanged for positions without a tap
// Use the LSB output bit (q[0]) to produce the next value for positions with a tap
always @(posedge clk) begin
    // Step 4: Implement the sequential logic
    // Use a case statement or conditional logic to handle the reset condition
    if (reset) begin
        // Step 5: Implement the reset logic
        // Reset the output signal q to 32'h1 on reset
        q <= 32'h1;
    end else begin
        // Step 6: Implement the clock edge detection
        // Use the posedge keyword to detect the positive edge of the clock signal
        // Update the output signal q based on the Galois LFSR logic
        reg [31:0] next_q;
        next_q[31] = q[30] ^ q[21] ^ q[1] ^ q[0];
        next_q[30:22] = q[29:21];
        next_q[21] = q[20] ^ q[1] ^ q[0];
        next_q[20:2] = q[19:1];
        next_q[1] = q[0] ^ q[0];
        next_q[0] = q[0];
        q <= next_q;
    end
end

endmodule