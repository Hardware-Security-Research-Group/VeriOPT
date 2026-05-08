// Step 1: Declare the module
module right_shifter(
    input clk,
    input d,
    output reg [7:0] q
);

// Step 2: Define the register
reg [7:0] q; // 8-bit register to store the shift result

// Step 3: Initialize the register
initial q = 8'd0; // Initialize the q register to 0

// Step 4: Shift the register
always @(posedge clk) begin
    // Step 5: Insert the new input bit and shift the register
    q <= {d, q[7:1]}; // Shift the contents of the q register to the right by one bit and insert the new input bit d into the most significant position
end

// No need for Step 6 as the output is already assigned in the always block

endmodule