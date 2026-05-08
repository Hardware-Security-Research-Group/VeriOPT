// Step 1: Declare the Module and Ports
module TopModule (
    input [3:0] x,        // 4-bit input x
    input [3:0] y,        // 4-bit input y
    output [4:0] sum      // 5-bit output sum, including overflow
);

// Step 2: Define Internal Wires
wire [3:0] carry;         // Internal carry wires for each full adder

// Full Adder Logic: Define each full adder for each bit position
// Full Adder for bit 0
assign sum[0] = x[0] ^ y[0] ^ 1'b0;  // XOR for sum, carry-in is 0
assign carry[0] = (x[0] & y[0]) | (1'b0 & (x[0] ^ y[0])); // AND-OR for carry

// Full Adder for bit 1
assign sum[1] = x[1] ^ y[1] ^ carry[0];  // XOR for sum
assign carry[1] = (x[1] & y[1]) | (carry[0] & (x[1] ^ y[1])); // AND-OR for carry

// Full Adder for bit 2
assign sum[2] = x[2] ^ y[2] ^ carry[1];  // XOR for sum
assign carry[2] = (x[2] & y[2]) | (carry[1] & (x[2] ^ y[2])); // AND-OR for carry

// Full Adder for bit 3
assign sum[3] = x[3] ^ y[3] ^ carry[2];  // XOR for sum
assign carry[3] = (x[3] & y[3]) | (carry[2] & (x[3] ^ y[3])); // AND-OR for carry

// Step 4: Assign the Overflow Bit
assign sum[4] = carry[3];  // Overflow bit

// The sum[4:0] now holds the complete result with overflow

endmodule