// Step 5: Define the 8-bit Adder Module
module adder_8bit (
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Using Verilog's arithmetic operators to perform addition
    assign {Co, y} = a + b + Cin;
endmodule

// Step 1: Declare the Module and Ports
module adder_16bit (
    input [15:0] a,     // 16-bit input operand A
    input [15:0] b,     // 16-bit input operand B
    input Cin,          // Carry-in input
    output [15:0] y,    // 16-bit output representing the sum of A and B
    output Co           // Carry-out output
);

    // Step 2: Internal Wire Declaration for Carry
    wire carry; // This wire connects the carry-out of the first 8-bit adder to the carry-in of the second 8-bit adder

    // Step 3: Instantiate the First 8-bit Adder
    adder_8bit adder1 (
        .a(a[7:0]),     // Lower 8 bits of input operand A
        .b(b[7:0]),     // Lower 8 bits of input operand B
        .Cin(Cin),      // Carry-in for the first 8-bit adder
        .y(y[7:0]),     // Output lower 8 bits of the sum
        .Co(carry)      // Carry-out of the first 8-bit adder, connected to the carry wire
    );

    // Step 4: Instantiate the Second 8-bit Adder
    adder_8bit adder2 (
        .a(a[15:8]),    // Upper 8 bits of input operand A
        .b(b[15:8]),    // Upper 8 bits of input operand B
        .Cin(carry),    // Carry-in for the second 8-bit adder from the first adder's carry-out
        .y(y[15:8]),    // Output upper 8 bits of the sum
        .Co(Co)         // Carry-out of the second 8-bit adder, output as Co
    );

endmodule