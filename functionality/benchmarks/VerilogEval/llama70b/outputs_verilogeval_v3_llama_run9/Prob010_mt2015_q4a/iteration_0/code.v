// Step 1: Declare the module
module TopModule(
    // Step 1b: Specify the input ports x and y
    input x,
    input y,
    // Step 1c: Specify the output port z
    output reg z
);

// Step 2: Implement the boolean function
// Step 2a: Calculate the XOR of x and y (x^y)
// Step 2b: Perform a bitwise AND operation between the result of the XOR operation and x
// Step 3: Assign the result to the output port z
// Step 3a: Assign the result of the bitwise AND operation to the output port z
// Step 4: Write the Verilog code
// Step 4a: Use the assign statement to directly implement the boolean function
always @(x or y) begin
    // Calculate the XOR of x and y (x^y)
    // and perform a bitwise AND operation with x
    z = (x ^ y) & x;
    // Assign the result to the output port z
end

endmodule