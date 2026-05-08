// Step 1: Declare the module TopModule with input and output ports as specified.
module TopModule(
    input [3:0] x,
    input [3:0] y,
    output [4:0] sum
);

// Step 2: Declare internal wires to store the carry from each full adder.
wire c1, c2, c3;

// Step 3: Implement a 4-bit adder using full adders.
// Step 3a: The first full adder should add the least significant bits of x and y, and produce the least significant bit of sum and a carry.
assign sum[0] = x[0] ^ y[0] ^ 1'b0; // sum = a ^ b ^ cin
assign c1 = (x[0] & y[0]) | (x[0] & 1'b0) | (y[0] & 1'b0); // cout = (a & b) | (a & cin) | (b & cin)

// Step 3b: The second full adder should add the second least significant bits of x and y, and the carry from the first full adder, and produce the second least significant bit of sum and a carry.
assign sum[1] = x[1] ^ y[1] ^ c1; // sum = a ^ b ^ cin
assign c2 = (x[1] & y[1]) | (x[1] & c1) | (y[1] & c1); // cout = (a & b) | (a & cin) | (b & cin)

// Step 3c: The third full adder should add the third least significant bits of x and y, and the carry from the second full adder, and produce the third least significant bit of sum and a carry.
assign sum[2] = x[2] ^ y[2] ^ c2; // sum = a ^ b ^ cin
assign c3 = (x[2] & y[2]) | (x[2] & c2) | (y[2] & c2); // cout = (a & b) | (a & cin) | (b & cin)

// Step 3d: The fourth full adder should add the most significant bits of x and y, and the carry from the third full adder, and produce the most significant bit of sum and the overflow bit.
assign sum[3] = x[3] ^ y[3] ^ c3; // sum = a ^ b ^ cin
assign sum[4] = (x[3] & y[3]) | (x[3] & c3) | (y[3] & c3); // overflow = (a & b) | (a & cin) | (b & cin)

// Step 4: Assign the output sum to the result of the 4-bit adder, including the overflow bit.
// No additional code is needed here as sum is already assigned in the previous steps.

endmodule