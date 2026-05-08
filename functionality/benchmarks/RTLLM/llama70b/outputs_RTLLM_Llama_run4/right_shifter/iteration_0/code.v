module right_shifter(
    input clk,
    input d,
    output reg [7:0] q
);

// Step 1: Declare the module
// Module right_shifter is declared with input ports clk, d and output port q

// Step 2: Initialize the register
initial q = 8'd0; // Initialize q to 0 using the initial statement

// Step 3: Right shift the register and Step 4: Insert the new input bit
always @(posedge clk) begin
    // Step 3: Right shift the register by 1 bit
    q <= {d, q[7:1]}; // Right shift q by 1 bit and insert the new input bit d into the most significant position
end

// Step 5: Assign the output
// The output q is assigned to the result of the right shift operation in the always block above

endmodule