// Step 1: Define the module TopModule with the specified interface
module TopModule(
    input [3:0] x, // 4-bit input x
    output f      // 1-bit output f
);

// Step 2: Analyze the Karnaugh map and determine the logic expression for f
// Based on the Karnaugh map, the output f is 1 for the following combinations:
// x[3]x[2]x[1]x[0] = 0000, 0010, 1100, 1101, 1111, 1010

// Step 3: Implement the logic expression for f in Verilog
// Using the combinations from Step 2, we can write the logic expression for f
assign f = (x == 4'b0000) | (x == 4'b0010) | (x == 4'b1100) | (x == 4'b1101) | (x == 4'b1111) | (x == 4'b1010);
// This expression directly implements the required functionality based on the Karnaugh map analysis

endmodule