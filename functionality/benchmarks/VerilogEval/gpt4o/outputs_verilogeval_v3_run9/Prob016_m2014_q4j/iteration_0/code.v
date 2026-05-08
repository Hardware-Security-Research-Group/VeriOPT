module TopModule (
    input [3:0] x,  // 4-bit input x
    input [3:0] y,  // 4-bit input y
    output [4:0] sum // 5-bit output sum including overflow
);

// Wires for carry-in and carry-out between full adders
wire c0, c1, c2, c3;

// Step 1: Implement the full adder for each bit
// Full Adder for bit 0
assign sum[0] = x[0] ^ y[0]; // Initial sum without carry-in
assign c0 = (x[0] & y[0]);   // Initial carry-out

// Full Adder for bit 1
assign sum[1] = x[1] ^ y[1] ^ c0;
assign c1 = (x[1] & y[1]) | (x[1] & c0) | (y[1] & c0);

// Full Adder for bit 2
assign sum[2] = x[2] ^ y[2] ^ c1;
assign c2 = (x[2] & y[2]) | (x[2] & c1) | (y[2] & c1);

// Full Adder for bit 3
assign sum[3] = x[3] ^ y[3] ^ c2;
assign c3 = (x[3] & y[3]) | (x[3] & c2) | (y[3] & c2);

// Step 2: Connect full adders and generate the overflow bit
assign sum[4] = c3; // The final carry-out is the overflow bit

endmodule