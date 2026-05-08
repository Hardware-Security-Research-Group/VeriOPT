// Step 1: Declare the module
module right_shifter(
    input clk, // Clock signal used for synchronous operation
    input d,   // Input signal to be right-shifted
    output [7:0] q // Output signal representing the result of the right shift operation
);

// Step 2: Define the register
reg [7:0] q; // Define a register q with a width of 8 bits

// Step 3: Initialize the register
initial q = 8'd0; // Initialize the q register to 0 using the initial statement

// Step 4 and 5: Right-shift the register and insert the new input bit
always @(posedge clk) begin
    // Step 4: Right-shift the register by one bit
    // Step 5: Insert the new input bit d into the most significant position of the q register
    q <= {d, q[7:1]}; // Right-shift the register and insert the new input bit
end

// Step 6: Assign the output (already done in the port declaration)

endmodule