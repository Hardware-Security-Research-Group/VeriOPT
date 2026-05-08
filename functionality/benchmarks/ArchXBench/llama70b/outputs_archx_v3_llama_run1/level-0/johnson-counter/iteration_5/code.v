// Module: johnson_counter4
// Description: 4-bit Johnson Counter (Twisted Ring Counter)
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the internal registers
// Fix: Initialize q_reg to 0000 directly to set the initial value of the counter
reg [3:0] q_reg = 4'b0000; // Internal register to store the output value, initialized to 0000

// Step 2: Initialize the output vector and implement shift and feedback logic
// Fix: Modify the always block to correctly implement the Johnson counter
always @(posedge clk or posedge rst) begin
    // Step 2b: Check if the reset signal is high
    if (rst) begin
        // Step 1a: Initialize the output vector to 4'b0000
        q_reg <= 4'b0000; // Initialize q to 0000 on reset
    end else begin
        // Step 2d: Shift right and feed back inverted MSB to LSB
        // This implements the state sequence: 0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000
        // Fix: Shift right and feed back inverted MSB to LSB
        q_reg <= {~q_reg[3], q_reg[3:1]}; // Shift right and feed back inverted MSB to LSB
    end
end

// Step 3 and 4: The state sequence and output assignment are handled implicitly
// by the always block and the continuous assignment of q to the output port
// Fix: Assign the internal register to the output port
assign q = q_reg; // Assign the internal register to the output port

endmodule