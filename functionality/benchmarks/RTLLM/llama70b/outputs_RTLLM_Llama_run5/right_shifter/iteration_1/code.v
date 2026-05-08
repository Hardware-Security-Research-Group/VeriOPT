// Step 1: Declare the module and its ports
module right_shifter(
    // Input ports
    input clk,  // Clock signal used for synchronous operation
    input d,    // Input signal to be right-shifted

    // Output ports
    output reg [7:0] q  // Output signal representing the result of the right shift operation
);

// Step 2: Initialize the output
// Using initial statement to initialize the output q to 0
initial q = 8'd0;  

// Step 3: Implement the right shift operation
// Using an always block to perform the right shift operation on the q register on each rising edge of the clock
always @(posedge clk) begin  
    // Right-shift the contents of the q register by 1 bit 
    // and assign the most significant bit (q[7]) of the register the value of the input signal (d)
    q <= {d, q[7:1]};  
end

// Step 4: Ensure correct initialization and update of the register
// This step is implicitly handled in the always block and the initial statement

endmodule