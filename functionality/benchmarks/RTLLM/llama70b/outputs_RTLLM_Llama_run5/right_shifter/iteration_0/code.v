// Step 1: Declare the module and its ports
module right_shifter(
    // Input ports
    input clk,  // Clock signal used for synchronous operation
    input d,    // Input signal to be right-shifted

    // Output ports
    output [7:0] q  // Output signal representing the result of the right shift operation
);

// Step 2: Declare the internal register
reg [7:0] q;  // Declare a register q of size 8 bits to store the shifted value
initial q = 8'd0;  // Initialize the register q to 0 using the initial statement

// Step 3: Implement the right shift operation
always @(posedge clk) begin  // Use an always block to perform the right shift operation on the q register on each rising edge of the clock
    // Right-shift the contents of the q register by 1 bit using the >> operator
    q <= {d, q[7:1]};  // Assign the most significant bit (q[7]) of the register the value of the input signal (d)
end

// Step 4: Ensure correct initialization and update of the register
// This step is implicitly handled in the always block and the initial statement

endmodule