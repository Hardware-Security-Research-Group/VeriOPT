module johnson_counter4 (
    input clk,         // Clock input
    input rst,         // Synchronous reset (active high)
    output reg [3:0] q // Output vector representing internal state
);

// Step 2: Register Declaration
// Declare a 4-bit register q to store the current state of the counter
// Initialization is handled in the reset logic
// Step 3: Synchronous Logic
always @(posedge clk or posedge rst) begin
    // Step 4: Reset Logic
    // On the assertion of the synchronous reset, set q to 4'b0000
    if (rst) begin
        q <= 4'b0000;
    end else begin
        // Step 5: Johnson Counter Logic
        // On each rising edge of the clock, shift the q register to the left
        // The new least significant bit (LSB) should be the inverted most significant bit (MSB) of q
        q <= {q[2:0], ~q[3]};
    end
end

// Step 6: Output Assignment
// The output q naturally reflects the state of the register
// No additional assignment logic is needed
endmodule