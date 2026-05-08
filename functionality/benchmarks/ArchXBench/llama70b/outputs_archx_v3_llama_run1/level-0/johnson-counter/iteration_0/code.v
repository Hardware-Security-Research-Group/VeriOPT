// Module: johnson_counter4
// Description: 4-bit Johnson Counter (Twisted Ring Counter)
module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the internal registers
reg [3:0] q; // Output vector representing internal state

// Step 2: Initialize the output vector and implement shift and feedback logic
always @(posedge clk or posedge rst) begin
    // Step 2b: Check if the reset signal is high
    if (rst) begin
        // Step 1a: Initialize the output vector to 4'b0000
        q <= 4'b0000; // Initialize q to 0000 on reset
    end else begin
        // Step 2d: Shift left and feed back inverted MSB to LSB
        q <= {q[2:0], ~q[3]}; // Shift left and feed back inverted MSB to LSB
    end
end

// Step 3 and 4: The state sequence and output assignment are handled implicitly
// by the always block and the continuous assignment of q to the output port

endmodule