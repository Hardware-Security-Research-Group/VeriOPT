// Step 1: Define the module interface
module TopModule(
    input [3:0] x,
    input [3:0] y,
    output [4:0] sum
);

// Step 2: Determine the number of full adders required
// We need 4 full adders to add the corresponding bits of x and y

// Step 3: Define the full adder logic
// Each full adder will have three inputs: two bits from x and y, and a carry-in bit
// Each full adder will have two outputs: a sum bit and a carry-out bit

// Step 4: Implement the full adder logic
// Use the following logic for each full adder:
// sum = x XOR y XOR carry-in
// carry-out = (x AND y) OR (x AND carry-in) OR (y AND carry-in)

// Step 5: Connect the full adders
// Connect the full adders in a chain, with the carry-out bit from each full adder connected to the carry-in bit of the next full adder
wire c0, c1, c2, c3;
assign c0 = 1'b0; // Initial carry-in for the least significant full adder
assign sum[0] = x[0] ^ y[0] ^ c0; // Sum for the least significant full adder
assign c1 = (x[0] & y[0]) | (x[0] & c0) | (y[0] & c0); // Carry-out for the least significant full adder

assign sum[1] = x[1] ^ y[1] ^ c1; // Sum for the second full adder
assign c2 = (x[1] & y[1]) | (x[1] & c1) | (y[1] & c1); // Carry-out for the second full adder

assign sum[2] = x[2] ^ y[2] ^ c2; // Sum for the third full adder
assign c3 = (x[2] & y[2]) | (x[2] & c2) | (y[2] & c2); // Carry-out for the third full adder

assign sum[3] = x[3] ^ y[3] ^ c3; // Sum for the most significant full adder
assign sum[4] = (x[3] & y[3]) | (x[3] & c3) | (y[3] & c3); // Most significant bit (overflow)

// Step 6: Assign the output
// Assign the sum output to the result of the full adder chain, including the overflow bit
// Already done in the above steps

endmodule