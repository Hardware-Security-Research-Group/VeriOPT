// Step 1: Declare the module and its ports
module right_shifter (
    // Input ports
    input clk, // Clock signal used for synchronous operation
    input d,   // Input signal to be right-shifted
    // Output ports
    output reg [7:0] q // Output signal representing the result of the right shift operation
);

// Step 2: Initialize the q register
// The reg declaration has been moved to the module declaration to avoid conflict
// Initialize the q register to 0
initial q = 8'd0; 

// Step 3: Implement the right shift operation
always @(posedge clk) begin // Use an always block to perform the right shift operation on each rising edge of the clock
    // Right-shift the contents of the q register by 1 bit and assign the most significant bit the value of the input signal d
    q <= {d, q[7:1]}; // This is equivalent to q <= (q >> 1) and q[7] <= d
end

// Step 4: Assign the output
// No explicit assignment needed, as the output port q is already connected to the register q

endmodule