module TopModule(
    input clk,
    input reset,
    output reg [31:0] q
);

// Step 1: Define the module interface
// The module interface has been defined above as per the problem statement

// Step 2: Initialize the LFSR
// Define the initial value of the LFSR as 32'h1
// Define the reset logic to reset the LFSR to its initial value when reset is low
always @(posedge clk) begin
    if (~reset) begin // Fix: Inverted the reset signal to make it active low
        // Reset the LFSR to its initial value when reset is low
        q <= 32'h1;
    end else begin
        // Step 3: Define the LFSR taps
        // Define the tap positions as 32, 22, 2, and 1
        // Calculate the next state of the LFSR
        reg [31:0] next_q;
        reg feedback;
        // Fix: Corrected the tap positions to 0, 2, 22, and 31
        // Note: Since Verilog is 0-indexed, the tap positions should be 31, 21, 1, and 0
        feedback <= q[31] ^ q[21] ^ q[1] ^ q[0];
        // Fix: Right-shift the bits to calculate the next state
        next_q[31:1] <= q[30:0];
        // Fix: Update the most significant bit with the feedback
        next_q[0] <= feedback;
        
        // Update the LFSR with the next state
        q <= next_q;
    end
end

endmodule