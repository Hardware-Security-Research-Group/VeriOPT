// Step 1: Define the module and its ports
module TopModule(
    input [3:0] x,  // 4-bit input x
    input [3:0] y,  // 4-bit input y
    output [4:0] sum  // 5-bit output sum
);

// Step 2: Determine the adder architecture
// We will use four full adders to perform the addition

// Step 3: Implement the full adders
// Create a full adder module that takes three input bits and produces two output bits
module full_adder(
    input a,  // input bit a
    input b,  // input bit b
    input cin,  // input carry bit
    output sum,  // output sum bit
    output cout  // output carry bit
);
    assign sum = a ^ b ^ cin;  // Calculate sum using XOR operation
    assign cout = (a & b) | (a & cin) | (b & cin);  // Calculate carry using AND and OR operations
endmodule

// Step 4: Connect the full adders
// Connect the input bits from x and y to the corresponding full adders
// Connect the carry output from each full adder to the carry input of the next full adder
wire c0, c1, c2, c3;  // Declare wires for carry bits
full_adder fa0(x[0], y[0], 1'b0, sum[0], c0);  // Instantiate full adder for least significant bit
full_adder fa1(x[1], y[1], c0, sum[1], c1);  // Instantiate full adder for second least significant bit
full_adder fa2(x[2], y[2], c1, sum[2], c2);  // Instantiate full adder for third least significant bit
full_adder fa3(x[3], y[3], c2, sum[3], c3);  // Instantiate full adder for most significant bit

// Step 5: Handle the overflow bit
// The most significant bit of the sum output will be the overflow bit
assign sum[4] = c3;  // Assign overflow bit to most significant bit of sum output

// Step 6: Assign the output
// Assign the output sum based on the sum and carry outputs from the full adders
// Already done in the full adder instantiations

endmodule