// Step 1: Define the module and parameters
// This module implements a 4-bit Johnson counter
module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q // Declare q as a reg here to fix the error
);

// Step 2: Implement the D flip-flops
// No need for a separate reg declaration for q, it's already declared above

// Step 3: Implement the shift and feedback logic
// Step 4: Implement the synchronous reset
// Step 6: Write the Verilog code
always @(posedge clk or posedge rst) begin
    // Step 4: Implement the synchronous reset
    if (rst) begin
        // Initialize the output vector q to 4'b0000
        q <= 4'b0000;
    end else begin
        // Step 3: Implement the shift and feedback logic
        // On each rising clock edge, shift the contents of the shift register left by one bit
        // Feed back the inverted MSB (most significant bit) to the LSB (least significant bit)
        // This logic produces the state sequence: 0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000
        q <= {q[2:0], ~q[3]};
    end
end

endmodule