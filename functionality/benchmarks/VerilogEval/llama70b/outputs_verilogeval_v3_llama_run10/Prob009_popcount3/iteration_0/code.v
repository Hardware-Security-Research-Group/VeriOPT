module TopModule(
    input [2:0] in,
    output [1:0] out
);

// Step 1: Declare the module
// Step 1a: Declare the module name and input/output ports.
// Step 1b: Specify the width of the input and output vectors.

// Step 2: Initialize variables
// Step 2a: Declare variables to store the count of '1's.
reg [1:0] count;
// Step 2b: Initialize the variables to 0.
always @(in) begin
    count = 2'b00;
    // Step 3: Count the '1's
    // Step 3a: Iterate through each bit of the input vector.
    // Step 3b: Check if the current bit is '1'.
    // Step 3c: Increment the count if the current bit is '1'.
    if (in[0] == 1'b1) count = count + 1'b1;
    if (in[1] == 1'b1) count = count + 1'b1;
    if (in[2] == 1'b1) count = count + 1'b1;
    // Step 4: Assign the output
    // Step 4a: Assign the count to the output vector.
    // Step 4b: Ensure that the count is represented correctly in the 2-bit output vector.
    out = count;
end

endmodule