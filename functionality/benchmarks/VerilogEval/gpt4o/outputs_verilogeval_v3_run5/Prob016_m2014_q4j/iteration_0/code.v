// Step 1: Define the Module Interface
module TopModule (
    input [3:0] x,          // 4-bit input x
    input [3:0] y,          // 4-bit input y
    output [4:0] sum        // 5-bit output sum including overflow
);

// Step 2: Declare internal wires for sum and carry
wire [3:0] sum_bits;       // Holds the sum for each bit
wire [3:0] carry;          // Holds the carry for each bit

// Step 3: Implement Full Adder Logic for each bit
// Full Adder for bit 0
assign sum_bits[0] = x[0] ^ y[0];         // Sum for bit 0
assign carry[0] = x[0] & y[0];            // Carry for bit 0

// Full Adder for bit 1
assign sum_bits[1] = x[1] ^ y[1] ^ carry[0]; // Sum for bit 1
assign carry[1] = (x[1] & y[1]) | (carry[0] & (x[1] ^ y[1])); // Carry for bit 1

// Full Adder for bit 2
assign sum_bits[2] = x[2] ^ y[2] ^ carry[1]; // Sum for bit 2
assign carry[2] = (x[2] & y[2]) | (carry[1] & (x[2] ^ y[2])); // Carry for bit 2

// Full Adder for bit 3
assign sum_bits[3] = x[3] ^ y[3] ^ carry[2]; // Sum for bit 3
assign carry[3] = (x[3] & y[3]) | (carry[2] & (x[3] ^ y[3])); // Carry for bit 3

// Step 4: Assign the final sum
assign sum = {carry[3], sum_bits}; // Concatenating the final carry with sum bits to form the 5-bit output

endmodule