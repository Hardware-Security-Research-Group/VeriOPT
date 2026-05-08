// Define the 8-bit Full Adder Submodule
module adder_8bit(
    input [7:0] a,       // 8-bit input operand A
    input [7:0] b,       // 8-bit input operand B
    input cin,           // Carry-in input
    output [7:0] sum,    // 8-bit output representing the sum
    output cout          // Carry-out output
);
    // Implement the 8-bit Full Adder Logic using combinational logic
    assign {cout, sum} = a + b + cin;
endmodule

// Define the 16-bit Full Adder Module
module adder_16bit(
    input [15:0] a,      // 16-bit input operand A
    input [15:0] b,      // 16-bit input operand B
    input Cin,           // Carry-in input
    output [15:0] y,     // 16-bit output representing the sum
    output Co            // Carry-out output
);

    // Declare wires for intermediate carry
    wire carry;          // Carry between the two 8-bit adders

    // Instantiate the first 8-bit Full Adder Module for lower 8 bits
    adder_8bit adder_lower (
        .a(a[7:0]),      // Connect lower 8 bits of input A
        .b(b[7:0]),      // Connect lower 8 bits of input B
        .cin(Cin),       // Connect carry-in input
        .sum(y[7:0]),    // Connect to lower 8 bits of output Y
        .cout(carry)     // Connect intermediate carry
    );

    // Instantiate the second 8-bit Full Adder Module for upper 8 bits
    adder_8bit adder_upper (
        .a(a[15:8]),     // Connect upper 8 bits of input A
        .b(b[15:8]),     // Connect upper 8 bits of input B
        .cin(carry),     // Connect intermediate carry as carry-in
        .sum(y[15:8]),   // Connect to upper 8 bits of output Y
        .cout(Co)        // Connect to carry-out output
    );

endmodule