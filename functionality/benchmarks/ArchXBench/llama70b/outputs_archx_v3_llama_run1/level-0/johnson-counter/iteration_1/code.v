// Module: johnson_counter4
// Description: 4-bit Johnson Counter (Twisted Ring Counter)
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the internal registers
// Fix: Renamed the internal register to q_reg to avoid naming conflict with the output port q
reg [3:0] q_reg; // Internal register to store the output value

// Step 2: Initialize the output vector and implement shift and feedback logic
always @(posedge clk or posedge rst) begin
    // Step 2a: Detect the rising edge of the clock signal or the reset signal
    // Step 2b: Check if the reset signal is high
    if (rst) begin
        // Step 1a: Initialize the output vector to 4'b0000
        q_reg <= 4'b0000; // Initialize q to 0000 on reset
    end else begin
        // Step 2d: Shift left and feed back inverted MSB to LSB
        // This implements the state sequence: 0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000
        q_reg <= {q_reg[2:0], ~q_reg[3]}; // Shift left and feed back inverted MSB to LSB
    end
end

// Step 3 and 4: The state sequence and output assignment are handled implicitly
// by the always block and the continuous assignment of q to the output port
// Fix: Added a continuous assignment statement to assign the value of q_reg to the output port q
assign q = q_reg; // Assign the internal register to the output port

endmodule