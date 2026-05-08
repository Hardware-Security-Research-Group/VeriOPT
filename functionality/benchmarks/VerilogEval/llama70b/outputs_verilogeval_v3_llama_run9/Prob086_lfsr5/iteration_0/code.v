module TopModule(
    input  clk,
    input  reset,
    output [4:0] q
);
// Step 1: Initialize the LFSR output
// Step 1a: Define the reset logic to set q to 1 when reset is high
// Step 1b: Use a synchronous reset to initialize the LFSR output
reg [4:0] q_reg; // Register to store the current state of the LFSR
always @(posedge clk or posedge reset) begin
    if (reset) begin // If reset is high, set q to 1
        q_reg <= 5'b10000; // Initialize q to 1
    end else begin // Otherwise, update q based on the LFSR logic
        // Step 3: Implement the LFSR logic
        // Step 3a: Define the LFSR shift logic to shift the bits right
        // Step 3b: Define the XOR logic to combine the tapped bits with the LSB output bit
        // Step 4: Compute the next state
        // Step 4a: Define the next state logic to compute q_next
        // Step 4b: Use the next state logic to update the LFSR output (q)
        q_reg <= {q_reg[3] ^ q_reg[1], q_reg[4:1]}; // Update q based on the LFSR logic
    end
end
// Step 5: Update the LFSR output
// Step 5a: Define the clock edge detection logic
// Step 5b: Update the LFSR output (q) with the next state (q_next) on the positive edge of the clock
assign q = q_reg; // Assign the updated q value to the output
endmodule