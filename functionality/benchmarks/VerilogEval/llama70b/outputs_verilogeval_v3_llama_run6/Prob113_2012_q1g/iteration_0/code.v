// step1: Declare the module TopModule with the specified interface
module TopModule(
    input [3:0] x, 
    output f
);

// step2: Analyze the Karnaugh map to identify the minterms
// The minterms are identified as follows:
// - x[2]x[3] = 00, x[0]x[1] = 00 (minterm: x[3]x[2]x[1]x[0] = 0000)
// - x[2]x[3] = 00, x[0]x[1] = 10 (minterm: x[3]x[2]x[1]x[0] = 0010)
// - x[2]x[3] = 11, x[0]x[1] = 00 (minterm: x[3]x[2]x[1]x[0] = 1100)
// - x[2]x[3] = 11, x[0]x[1] = 01 (minterm: x[3]x[2]x[1]x[0] = 1101)
// - x[2]x[3] = 11, x[0]x[1] = 11 (minterm: x[3]x[2]x[1]x[0] = 1111)
// - x[2]x[3] = 10, x[0]x[1] = 00 (minterm: x[3]x[2]x[1]x[0] = 1000)
// - x[2]x[3] = 10, x[0]x[1] = 01 (minterm: x[3]x[2]x[1]x[0] = 1001)
// - x[2]x[3] = 10, x[0]x[1] = 10 (minterm: x[3]x[2]x[1]x[0] = 1010)

// step3: Identify the minterms and write the Verilog code to implement the function f
// step4: Use logical operations (AND, OR) to combine the minterms
assign f = (x == 4'b0000) | (x == 4'b0010) | (x == 4'b1100) | (x == 4'b1101) | (x == 4'b1111) | (x == 4'b1000) | (x == 4'b1001) | (x == 4'b1010);

// step5: Use the assign statement to assign the result of the logical operations to the output port f
// The above assign statement already implements this step

endmodule